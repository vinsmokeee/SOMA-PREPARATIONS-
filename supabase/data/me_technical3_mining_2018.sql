-- ME Paper III (Technical, Mining): BCSE 2018, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'mining', 'Mining' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'mining') is null then raise exception 'unknown specialisation mining'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Plaster of Paris (PoP) is manufactured from', null, 'Plaster of Paris is made by heating (calcining) gypsum to about 150 °C, which drives off most of its water to give the hemihydrate CaSO₄·½H₂O.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mining", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Quartzite', false, 1), ('B', 'Dolomite', false, 2), ('C', 'Limestone', false, 3), ('D', 'Gypsum', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Coal deposit in Bhutan is located in', null, 'Bhutan''s coal occurs in the south-eastern foothills - the coal mines (e.g. Habrang, Tshophangma, Rishore) are in Samdrup Jongkhar Dzongkhag.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mining", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Central Bhutan', false, 1), ('B', 'South-western Bhutan', false, 2), ('C', 'Northern Bhutan', false, 3), ('D', 'South-eastern Bhutan', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ground vibrations due to blasting operations in mines are measured using', null, 'A blast seismograph (vibration monitor) records ground vibration as peak particle velocity (and air overpressure).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mining", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Seismograph', true, 1), ('B', 'Altimeter', false, 2), ('C', 'Barometer', false, 3), ('D', 'Clinometer', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Specific gravity of quartzite is', null, 'Quartzite is almost pure quartz: specific gravity about 2.65, i.e. about 2.7 (2.6-2.8).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mining", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2.5', false, 1), ('B', '2.9', false, 2), ('C', '2.7', true, 3), ('D', '2.2', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Common example of sedimentary rock is', null, 'Limestone is a sedimentary rock; quartzite and marble are metamorphic and granite igneous.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mining", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Limestone', true, 1), ('B', 'Quartzite', false, 2), ('C', 'Granite', false, 3), ('D', 'Marble', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Magnesium metal can also be obtained from', null, 'Dolomite, CaMg(CO₃)₂, is an ore of magnesium metal (e.g. the Pidgeon process); limestone and marble are mainly CaCO₃.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mining", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gneiss', false, 1), ('B', 'Limestone', false, 2), ('C', 'Dolomite', true, 3), ('D', 'Marble', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the major content of quartzite?', null, 'Quartzite is made of quartz grains, so its main constituent is silica (SiO₂), often over 95%.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mining", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Magnesium', false, 1), ('B', 'Iron', false, 2), ('C', 'Alumina', false, 3), ('D', 'Silica', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Ferro Alloys is used in', null, 'Ferro alloys (ferro-silicon, ferro-manganese, ferro-chrome) are added in steel making to deoxidise the steel and add alloying elements.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mining", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dolomite Industry', false, 1), ('B', 'Steel Industry', true, 2), ('C', 'Marble Industry', false, 3), ('D', 'Cement Industry', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Mineral Development Policy (MDP) was introduced in Bhutan in', null, 'Bhutan''s Mineral Development Policy was issued by the Ministry of Economic Affairs in May 2017.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mining", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2017', true, 1), ('B', '2016', false, 2), ('C', '2010', false, 3), ('D', '2015', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Garland drain in the mines is necessary for which one of the following?', null, 'A garland (catch) drain around the mine intercepts surface runoff from the surrounding slopes and keeps rainwater out of the pit and benches.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mining", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'To segregate the minerals from overburden.', false, 1), ('B', 'To protect the mine road from rain water.', false, 2), ('C', 'To protect from rainwater entering the mine area during rainy season.', true, 3), ('D', 'To increase the production.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A mining engineer goes for a field visit to carry out pre-feasibility study of a stone deposit (quartzite). He finds out that the deposit has a strike length, thickness of the deposit and down dip extension of 150m, 50m and 30m respectively. What could be the estimated reserve of the quartzite deposit?', null, 'Volume = 150 × 50 × 30 = 225,000 m³; with the specific gravity of quartzite 2.7, reserve = 225,000 × 2.7 = 607,500 t.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mining", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '225000 metric tonnes', false, 1), ('B', '607500 metric tonnes', true, 2), ('C', '650000 metric tonnes', false, 3), ('D', '250000 metric tonnes', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Royalties & Mineral Rent for export of minerals from Bhutan is based on', null, 'Royalty on minerals exported in raw form is levied ad valorem - as a percentage of the value (with the minimum farm-gate price as the base), and set higher than for in-country use.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mining", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'As proposed by exporter', false, 1), ('B', 'Export based royalty', false, 2), ('C', 'Unit based', false, 3), ('D', 'Ad-valorem', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Department of Geology & Mines (DGM) usually collects funds for restoration of the mine/quarry after the end of lease term. What is the name of the fund?', null, 'The lessee deposits an Environmental Restoration Bond (ERB) with the Department as security, used for restoring the mine if the lessee does not do it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mining", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mines Restoration Fund', false, 1), ('B', 'Environment Restoration Fund', false, 2), ('C', 'Environment Fund', false, 3), ('D', 'Environment Restoration Bond fund', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Power gel is', null, 'Powergel is a brand of packaged (cartridged) emulsion explosive used for blasting - an explosive, not a detonator or fuse.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mining", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A Safety fuse', false, 1), ('B', 'An Explosive', true, 2), ('C', 'Tertiary Explosives', false, 3), ('D', 'A Detonator', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What are the major reforms that government wants to initiate with the introduction of Mineral Development Policy? (5 marks)', 'The Mineral Development Policy (Ministry of Economic Affairs, May 2017) aims to make the most of Bhutan''s mineral wealth while keeping mining environmentally friendly and socially responsible. The main reforms are:
1. Value addition and fair revenue - royalty is set lower for minerals processed or used inside the country and higher for minerals exported in raw form, charged ad valorem (as a share of value), so that more processing and jobs stay in Bhutan and the state gets a fair share of the resource rent.
2. Transparent allocation - mineral deposits explored and proven by the Department of Geology and Mines are to be allocated through open competitive bidding with pre-defined, publicly known criteria instead of first-come allotment; strategic minerals are leased at the government''s prerogative (for example to state-owned enterprises).
3. Security of tenure - the lease period is linked to the expected economic life of the mine, up to 30 years, encouraging long-term investment and proper mine planning.
4. Environment and communities - besides the EIA, a Social Impact Assessment is required; mine restoration and closure are strengthened; local communities are to share the benefits; safety standards are raised.
5. Institutions - the capacity of the Department and its monitoring and compliance systems are strengthened, a mineral information system is built, and the laws and rules are revised in line with the policy.', null, '[{"point": "Value addition and revenue: differential (ad valorem) royalty - lower for minerals processed/ used in the country, higher for raw export; fair share of resource rent for the state", "marks": 1.5}, {"point": "Allocation and tenure: deposits proven by DGM allocated through transparent competitive bidding with pre-set criteria; strategic minerals leased at the government''s prerogative (state-owned enterprise role); lease tenure linked to the economic life of the mine (up to 30 years)", "marks": 1.5}, {"point": "Environment and society: EIA plus a new Social Impact Assessment, restoration/ closure, benefit sharing with local communities, safety", "marks": 1}, {"point": "Institutions and regulation: stronger DGM capacity, monitoring and compliance, mineral information system, updated legislation (new mines and minerals Act/ rules) in line with the policy", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan mining law and policy (MMMA 1995, MMMR, Mineral Development Policy 2017, or the Act and rules now in force): an expert should check the model answer."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mining", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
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
  values ('ME', 'short_answer', 'Write down your views on Nationalization of Mining Sector. (5 marks)', 'Nationalisation means the state takes over the ownership and running of mines, either the whole sector or selected (strategic) minerals, through state-owned enterprises.
Arguments for it: minerals are finite national resources, so their profits should benefit all citizens rather than a few lease holders; the state can conserve minerals, plan for long-term domestic needs and ensure steady supply to national industries; environmental and safety rules may be followed better; it reduces illegal mining, under-reporting and concentration of wealth.
Arguments against it: state-owned companies may be less efficient and slower to make decisions; mining needs large capital, modern technology and skills; a state monopoly reduces competition and discourages private investment and entrepreneurs; private mine workers and businesses may lose income; there is risk of political interference.
My view: a balanced approach suits Bhutan - the state (through a state-owned company) controls strategic minerals of national importance, while other minerals stay open to the private sector, allocated transparently (e.g. by competitive bidding) and regulated strongly, with fair ad valorem royalty, strict environmental restoration and benefit sharing with communities. This gives the nation a fair share of the wealth without losing the efficiency and investment of private enterprise. (Any well-reasoned view is accepted.)', null, '[{"point": "Meaning: the state takes ownership/ control of mines (all or strategic minerals) through state-owned enterprises", "marks": 1}, {"point": "Arguments for: minerals are a national, finite resource; revenue and profits go to the state/ people; equitable sharing, less concentration of wealth; better conservation, environmental compliance and control of strategic minerals; stable supply to domestic industry", "marks": 1.5}, {"point": "Arguments against: SOEs may be less efficient, need large capital and skills, monopoly and less competition, discourages private investment and entrepreneurship, job losses in private sector, political interference", "marks": 1.5}, {"point": "Own balanced conclusion with reasons (e.g. state control of strategic minerals, private sector for others under strong regulation, transparent allocation and royalty)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mining", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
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
  values ('ME', 'short_answer', 'Define Strategic Minerals and give 2 examples in the context of Bhutan. (5 marks)', 'Strategic minerals are minerals of special importance to the nation. Under Bhutan''s Mineral Development Policy 2017 a mineral is treated as strategic if it is scarce and essential for domestic industries, or rare and of high value, or has national security implications. The lease of strategic minerals is the government''s prerogative (for example allotment to a state-owned enterprise rather than open leasing), and the Ministry keeps and reviews the list.
Examples in Bhutan: (1) coal - Bhutan has only small deposits (in Samdrup Jongkhar) and coal is an essential fuel and reductant for domestic ferro-alloy, cement and other industries; (2) gypsum - a limited deposit (Pemagatshel) needed by the domestic cement industry. (Dolomite has also been discussed, but as an abundant mineral its classification is debated.)', null, '[{"point": "Definition: minerals of special national importance - scarce and essential for domestic industries, or rare and of high value, or with national security implications", "marks": 2}, {"point": "Policy treatment: leasing is the government''s prerogative (e.g. allotted to state-owned enterprises); list kept and reviewed by the Ministry", "marks": 1}, {"point": "Two Bhutan examples with a reason, e.g. coal (scarce fuel needed by domestic ferro-alloy/ cement industries) and gypsum (limited deposit, needed by cement industry); dolomite also discussed", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan mining law and policy (MMMA 1995, MMMR, Mineral Development Policy 2017, or the Act and rules now in force): an expert should check the model answer.", "Examples of strategic minerals: the policy''s own list could not be opened - expert to confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mining", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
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
  values ('ME', 'short_answer', 'What are the activities required post mining? Why is it important and what are the implications if not carried out properly? (5 marks)', 'Post-mining (closure) activities: a final survey of the mined area; making the final benches and pit slopes stable (resloping, reducing height) and backfilling pits where possible; reshaping and terracing the overburden dumps with toe walls; building drains, check dams and settling ponds; spreading stored topsoil and revegetating with native grasses, shrubs and trees; removing or handing over buildings, machinery, scrap, oils and any explosives; fencing dangerous edges and putting up signs; monitoring slope stability, water quality and plant survival and maintaining the work; and finally handing the land back to the authorities.
Importance: it makes the site safe for people and livestock, restores the land and ecosystem for a useful later use (forest, farming, community use), protects streams and springs, fulfils the lease, environmental clearance and Environmental Restoration Bond conditions, and maintains the trust of the community.
If not done properly: unstable slopes and dumps can cause landslides and debris flows; erosion silts streams, irrigation channels and fields; water can be polluted; forest and habitat are lost; open pits and faces are dangerous; the landscape is scarred; communities suffer and complain; the lessee loses the ERB and faces legal action, and the government must pay for the restoration.', null, '[{"point": "Activities: final survey; making slopes/ benches stable, backfilling, dump reshaping; drainage, check dams, settling ponds; topsoil spreading and revegetation; removing structures, waste, scrap and explosives; fencing/ signs; monitoring and maintenance; handing back land", "marks": 2}, {"point": "Importance: safety of people and livestock, restore land and ecosystem, protect water, legal requirement (lease, EC, ERB), community trust/ social licence", "marks": 1.5}, {"point": "Implications if not done: landslides and dump failures, erosion and siltation of streams and farms, water pollution, loss of forest and habitat, dangerous open pits, scenic damage, conflict with communities, ERB forfeited and legal action, cost to government", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan mining law and policy (MMMA 1995, MMMR, Mineral Development Policy 2017, or the Act and rules now in force): an expert should check the model answer."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mining", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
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
  values ('ME', 'passage', 'CASE I
Mr. Sonam has applied for a mining license and the Department of Geology & Mines (DGM) has carried out the pre-feasibility study of a stone deposit (quartzite). The study team have found out that the deposit is a cliff with flat top and flat base and is feasible for operation as stone quarry. There is dry depression on either side of the deposit. It has a strike length of 200 meters, dip down extension of 30 meters and the thickness of 40 meters. Overburden encountered during the study is 5 meters. The Promoter wants to operate the mine for 10 years.

1. What are the advantages and disadvantages of operating a surface quarry? (12 marks)', 'Advantages of a surface quarry: (1) high recovery of the deposit - little stone is lost in pillars; (2) large machines can be used, giving high production and productivity; (3) lower cost per tonne than underground mining; (4) safer - no roof falls, gas or underground ventilation and lighting problems; (5) work is easy to see and supervise, and planning and blasting are simpler; (6) the quarry can be opened quickly with less development; (7) near-surface and lower-value material such as construction stone can be worked economically; (8) natural drainage on hillside quarries.
Disadvantages: (1) a large area of land and forest is disturbed and habitat lost; (2) overburden must be removed and dumped; (3) dust, noise, ground vibration and fly rock affect workers and neighbours; (4) erosion, slope failures and siltation of streams, especially in the monsoon; (5) a visible scar on the landscape; (6) rain and weather interrupt the work; (7) depth is limited - as the pit deepens the stripping ratio and cost rise; (8) restoration and closure are costly.', null, '[{"point": "Advantages (any five): high recovery, high production and productivity with large machines, lower cost per tonne, safer (no roof falls, gas, ventilation), easier supervision and simpler planning, quick start, can work low-grade/ near-surface deposits, flexible", "marks": 6}, {"point": "Disadvantages (any five): large land and forest disturbed, overburden and dumps, dust, noise, vibration and fly rock, erosion, landslides and siltation of streams, visual scar, weather (monsoon) stops work, limited by depth/ stripping ratio, restoration cost", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["No density is given in the case: the model answer assumes SG 2.7 for quartzite (as MCQ 4) and states its assumptions - other stated assumptions are accepted."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mining", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2018-case1', 1, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Mr. Sonam has applied for a mining license and the Department of Geology & Mines (DGM) has carried out the pre-feasibility study of a stone deposit (quartzite). The study team have found out that the deposit is a cliff with flat top and flat base and is feasible for operation as stone quarry. There is dry depression on either side of the deposit. It has a strike length of 200 meters, dip down extension of 30 meters and the thickness of 40 meters. Overburden encountered during the study is 5 meters. The Promoter wants to operate the mine for 10 years.

2. What would be the tentative geological reserve of the deposit? (8 marks)', 'Geological reserve = strike length × dip (down-dip) extension × thickness × specific gravity.
Volume = 200 m × 30 m × 40 m = 240,000 m³.
Taking the specific gravity of quartzite as 2.7 (not given in the case), tonnage = 240,000 × 2.7 = 648,000 t, i.e. about 0.65 million tonnes.
This is the tentative geological reserve; the mineable reserve will be somewhat less after allowing for bench slopes, barrier zones near the boundary and losses. Over the 10-year operation this allows about 64,800 t a year (about 216 t a day for 300 working days).', null, '[{"point": "Method: reserve = strike length × dip extension × thickness × specific gravity (bulk density)", "marks": 2}, {"point": "Volume = 200 × 30 × 40 = 240,000 m³", "marks": 3}, {"point": "Tonnage with SG ≈ 2.7 (quartzite, stated): 240,000 × 2.7 = 648,000 t (about 0.65 million t); note: geological reserve, mineable reserve less after losses/ slopes", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["No density is given in the case: the model answer assumes SG 2.7 for quartzite (as MCQ 4) and states its assumptions - other stated assumptions are accepted."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mining", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2018-case1', 2, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Mr. Sonam has applied for a mining license and the Department of Geology & Mines (DGM) has carried out the pre-feasibility study of a stone deposit (quartzite). The study team have found out that the deposit is a cliff with flat top and flat base and is feasible for operation as stone quarry. There is dry depression on either side of the deposit. It has a strike length of 200 meters, dip down extension of 30 meters and the thickness of 40 meters. Overburden encountered during the study is 5 meters. The Promoter wants to operate the mine for 10 years.

3. What could be the tentative overburden that will be generated from the quarry operation? (7 marks)', 'The deposit is a cliff with a flat top, so the 5 m of overburden covers the top surface of the deposit, whose plan area = strike length × thickness = 200 m × 40 m = 8,000 m².
Overburden (in place) = 8,000 m² × 5 m = 40,000 m³. Once excavated it swells; with a swell factor of about 1.3-1.5 about 52,000-60,000 m³ of loose material must be placed in the dump. If the overburden (soil and weathered rock) weighs about 1.8-2.0 t/m³, this is about 72,000-80,000 t.
Stripping ratio = 40,000 : 240,000 ≈ 0.17 : 1 by volume - a low, favourable ratio, and about 4,000 m³ of overburden a year over 10 years (more in the first years when the top is opened up).', null, '[{"point": "Overburden lies on the flat top: area = strike length × thickness = 200 × 40 = 8,000 m²", "marks": 2}, {"point": "OB volume = 8,000 × 5 = 40,000 m³ (in place); loose volume larger (× swell ~1.3-1.5 ≈ 52,000-60,000 m³) for dump planning", "marks": 3}, {"point": "Stripping ratio ≈ 40,000 : 240,000 = 0.17 : 1 by volume (low - favourable); tonnage if density ~1.8-2 t/m³ ≈ 72,000-80,000 t", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["No density is given in the case: the model answer assumes SG 2.7 for quartzite (as MCQ 4) and states its assumptions - other stated assumptions are accepted."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mining", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2018-case1', 3, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Mr. Sonam has applied for a mining license and the Department of Geology & Mines (DGM) has carried out the pre-feasibility study of a stone deposit (quartzite). The study team have found out that the deposit is a cliff with flat top and flat base and is feasible for operation as stone quarry. There is dry depression on either side of the deposit. It has a strike length of 200 meters, dip down extension of 30 meters and the thickness of 40 meters. Overburden encountered during the study is 5 meters. The Promoter wants to operate the mine for 10 years.

4. What kind of machineries and equipment will you suggest to operate the quarry and why? (9 marks)', 'The output is about 648,000 t over 10 years, i.e. about 65,000 t a year or 216 t a day, from a hard quartzite cliff worked top-down in benches. I would suggest:
- Drilling and blasting: an air compressor with jackhammers, or a small crawler (wagon) drill, because quartzite is hard and abrasive and must be blasted; exploder and circuit tester, and a licensed explosives magazine.
- Excavation and loading: one hydraulic excavator (about 0.9-1.5 m³ bucket) with a hydraulic rock breaker to break oversize boulders, and a wheel loader for stockpiles; a bulldozer to strip the 5 m overburden, build the access ramp and benches and maintain roads.
- Transport: two to three tippers/ dumpers of about 10-20 t, matched to the excavator and the haul distance to the crusher or stockyard.
- Processing: a jaw/ cone crusher with screens if the stone is sold as aggregate, and a weighbridge to record despatch (royalty).
- Support: a water tanker or sprinklers for dust suppression, a service/ maintenance vehicle, a generator if there is no grid power, and survey instruments (total station or GPS).
Reasons: the machines suit the modest production, hard rock and small benches on a cliff, give safe top-down working, and keep the cost per tonne low; numbers are matched so that loading and hauling are balanced.', null, '[{"point": "Drilling and blasting: air compressor with jackhammers or a small crawler/ wagon drill, blasting accessories (exploder, testing meter), explosives magazine - quartzite is hard and must be blasted", "marks": 2.5}, {"point": "Excavation and loading: hydraulic excavator (about 0.9-1.5 m³, with rock breaker for oversize), wheel loader; dozer for overburden removal, ramps and roads", "marks": 2.5}, {"point": "Transport and processing: tippers/ dumpers (about 10-20 t) sized to the excavator and haul distance; crusher and screens if aggregate is sold; weighbridge", "marks": 2}, {"point": "Support: water tanker/ sprinklers for dust, service vehicle, generator, survey instruments (total station/ GPS); reason - production about 65,000 t/yr (~216 t/day), cliff top-down benching, safety and cost", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["No density is given in the case: the model answer assumes SG 2.7 for quartzite (as MCQ 4) and states its assumptions - other stated assumptions are accepted."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mining", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2018-case1', 4, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Mr. Sonam has applied for a mining license and the Department of Geology & Mines (DGM) has carried out the pre-feasibility study of a stone deposit (quartzite). The study team have found out that the deposit is a cliff with flat top and flat base and is feasible for operation as stone quarry. There is dry depression on either side of the deposit. It has a strike length of 200 meters, dip down extension of 30 meters and the thickness of 40 meters. Overburden encountered during the study is 5 meters. The Promoter wants to operate the mine for 10 years.

5. Where will you suggest to dump the overburden in your mine plan? What would be the necessary mitigation measure required to be taken while you plan for overburden dump yard? (9 marks)', 'Site: I would place the overburden dump in one of the dry depressions on either side of the deposit - the one with the gentler, more stable floor and the shorter haul from the quarry top. It lies outside the quartzite, so no reserve is covered (sterilised), the depression holds the material naturally and the dump does not stand on a steep slope. The site must not be an active stream or the main drainage line, and must not be upslope of houses, farms or roads.
Mitigation measures: (1) remove and store topsoil separately for later reclamation; (2) build a toe wall or gabion wall at the downslope end of the dump; (3) if the depression carries water in the monsoon, keep a drain or culvert so runoff is not blocked; (4) dump in lifts (terraces) of about 5-10 m with berms, keep the overall slope at the angle of repose or flatter (about 26-28°) and compact the material; (5) keep a safety bund at the tipping edge and control vehicle movement; (6) provide garland drains around the dump and lead the water to a settling pond so silt does not reach streams; (7) revegetate finished terraces progressively and control dust; (8) inspect for cracks or bulging regularly, especially after heavy rain; (9) where possible use the overburden later to backfill mined-out benches.', null, '[{"point": "Site: in one of the dry depressions beside the deposit (outside the reserve, not over mineable rock), at a short haul, on stable ground; not in an active stream/ drainage line or upslope of settlements, roads or farms", "marks": 3}, {"point": "Before dumping: strip and store topsoil separately; foundation cleared; toe/ retaining wall or gabions at the base; culvert/ drain if the depression carries monsoon runoff", "marks": 2}, {"point": "Design and operation: dump in lifts/ terraces with berms, overall slope at or below the angle of repose (~26-28° or flatter), compaction, safety bund at the tipping edge", "marks": 2}, {"point": "Drainage and restoration: garland drains, settling pond, no dumping into water courses, progressive revegetation, monitoring for cracks/ movement; possible later backfill", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["No density is given in the case: the model answer assumes SG 2.7 for quartzite (as MCQ 4) and states its assumptions - other stated assumptions are accepted."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mining", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2018-case1', 5, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A promoter wants to set up a new cement plant at Gelephu.

1. What consideration would the promoter have taken initially to choose the location of the cement factory at Gelephu? (5 marks)', 'The promoter would have considered: (1) raw materials - availability of cement-grade limestone deposits within economic haul distance in the southern foothills, and access to other raw materials such as dolomite, quartzite/ sand, clay, and imported coal and gypsum; (2) transport and market - Gelephu is on flat land at the Indian border with road links to Assam and the railway, making it easy to bring in coal and gypsum and to send cement to markets in Bhutan and India; (3) infrastructure - reliable electricity (cement plants use a lot of power), water supply and road access; (4) land - availability of flat land for the plant, stockyards and colony at reasonable cost; (5) labour - availability of workers and services in a growing town; (6) environment and social aspects - distance from settlements, rivers and protected areas, and acceptance by the community; (7) government policies and incentives for industries in the region.', null, '[{"point": "Raw materials: nearness to cement-grade limestone and other raw materials (dolomite, quartzite, coal/ gypsum supply) in the southern foothills", "marks": 1.5}, {"point": "Access and market: flat land, road link to the Indian border/ railhead for coal and gypsum supply and for exporting cement; nearness to domestic/ Indian markets", "marks": 1.5}, {"point": "Infrastructure and other: power and water supply, labour, land availability and cost, environment (away from settlements/ protected areas), government incentives, climate", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan mining law and policy (MMMA 1995, MMMR, Mineral Development Policy 2017, or the Act and rules now in force): an expert should check the model answer."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mining", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2018-case2', 1, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A promoter wants to set up a new cement plant at Gelephu.

2. What additional studies, formalities and steps that needs to be taken in the initial stage for setting up the project? (10 marks)', 'Studies: (1) detailed geological exploration of the limestone deposit - mapping, drilling, sampling and chemical analysis to confirm the quality (CaO, MgO, SiO₂ etc.) and reserve for the plant''s life; (2) a market study of cement demand and prices in Bhutan and India; (3) a techno-economic feasibility study/ detailed project report - plant capacity, process (dry process), equipment, raw-material and fuel supply, costs, financing and returns; (4) site investigations - soil and foundation tests, flood risk and drainage, water availability.
Environmental and social: an Environmental Impact Assessment (and Social Impact Assessment) for both the cement plant and the limestone mine, with public consultation, to obtain environmental clearance; forest clearance if forest land is involved.
Formalities: register the company; obtain the industrial licence/ approval from the ministry responsible for industry (and FDI approval if there are foreign partners); obtain the land through lease or acquisition with the land authority and Dzongkhag; apply to the Department of Geology and Mines for a mining lease with the Final Mine Feasibility Study and mine plan, and deposit the Environmental Restoration Bond; get power and water connections, building and fire safety approvals, and other permits.
Steps: arrange finance, choose technology suppliers and contractors, build access roads and utilities, recruit and train staff, and prepare an implementation schedule.', null, '[{"point": "Studies: detailed geological exploration of limestone (drilling, sampling, quality and reserve), market study, techno-economic feasibility/ DPR (capacity, process, cost, financing), site investigations (geotechnical, hydrology)", "marks": 3}, {"point": "Environmental and social: EIA (and SIA) with public consultation; environmental clearance for plant and mine; forest clearance if forest land", "marks": 2.5}, {"point": "Formalities: company registration, industrial licence/ approval from the ministry, FDI approval if foreign investors, land lease/ acquisition (NLCS/ Dzongkhag), mining lease from DGM (FMFS, mine plan, ERB), power and water connections, trade and other permits, fire/ building approvals", "marks": 3}, {"point": "Steps: arrange finance, plan technology and contractors, infrastructure (roads, power), recruitment and training, implementation schedule", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan mining law and policy (MMMA 1995, MMMR, Mineral Development Policy 2017, or the Act and rules now in force): an expert should check the model answer."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mining", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2018-case2', 2, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A promoter wants to set up a new cement plant at Gelephu.

3. Apart from cement grade limestone, what other minerals are required for producing cement? (5 marks)', 'Cement clinker needs lime (from limestone) together with silica, alumina and iron oxide. Besides limestone, the plant needs: clay or shale (supplying silica and alumina); quartzite or sand as a silica corrective; bauxite or laterite as an alumina corrective; iron ore, laterite or mill scale as an iron corrective; gypsum (about 3-5%), ground with the clinker to control the setting time; and coal as the kiln fuel. For blended cements, fly ash, blast-furnace slag or natural pozzolana are added. Magnesium-rich material (dolomite) is kept low because MgO above about 5-6% makes the cement unsound.', null, '[{"point": "Correctives for silica and alumina: clay/ shale, quartzite or sand (silica), bauxite or laterite (alumina)", "marks": 2}, {"point": "Iron: iron ore/ laterite/ mill scale as iron corrective", "marks": 1}, {"point": "Gypsum added to clinker at grinding to control setting", "marks": 1}, {"point": "Fuel and blending: coal as fuel; fly ash, slag or pozzolana for blended cement (PPC/ PSC); dolomite only in small amount (MgO limit)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan mining law and policy (MMMA 1995, MMMR, Mineral Development Policy 2017, or the Act and rules now in force): an expert should check the model answer."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mining", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2018-case2', 3, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A promoter wants to set up a new cement plant at Gelephu.

4. What mitigation measures would you take up to minimize the environmental impact from operating the limestone mines? (10 marks)', 'Mitigation measures for the limestone mine:
- Land and forest: clear vegetation only in the area to be worked, in phases; strip and store topsoil; carry out progressive reclamation of finished benches and dumps and compensatory plantation.
- Slope stability: design benches with safe height, width and face angle; scale loose rock; monitor slopes.
- Overburden: place it on an engineered dump with a toe wall, terraces and drains; backfill mined-out areas where possible.
- Water: garland drains to keep clean water out of the mine; collect mine runoff in drains and settling ponds/ check dams before release; never dump into streams; manage oil and grease; monitor water quality.
- Air: wet drilling, water sprinkling of haul roads and working faces, covered and not overloaded trucks, speed limits, dust collectors at the crusher, green belts.
- Noise, vibration and fly rock: controlled blast design (correct burden, stemming and delays), blasting at fixed times with warnings and guards, monitoring with a seismograph, maintained machines and silencers, buffer zones from settlements.
- Management: implement the Environmental Management Plan and the clearance conditions, keep monitoring records, train workers, consult the community and handle complaints, and keep the Environmental Restoration Bond and closure plan up to date.', null, '[{"point": "Land and forest: clear only the needed area in phases, topsoil stored, progressive reclamation and plantation, compensatory plantation", "marks": 2}, {"point": "Slopes, dumps and water: proper bench design and stable slopes, engineered OB dumps with toe walls, garland drains, check dams and settling ponds, no dumping in streams, water quality monitoring", "marks": 3}, {"point": "Air and noise: wet drilling, water spraying of roads and faces, covered trucks, dust collectors at crusher, green belt; controlled blasting (proper design, delays, timing, warnings), machine maintenance, buffer zone", "marks": 3}, {"point": "Management: EMP and monitoring, compliance with EC conditions, waste/ oil management, community consultation and grievance redress, ERB and closure plan", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan mining law and policy (MMMA 1995, MMMR, Mineral Development Policy 2017, or the Act and rules now in force): an expert should check the model answer."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mining", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2018-case2', 4, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A promoter wants to set up a new cement plant at Gelephu.

5. What is OHS and why is it important in mining as well as in cement plants? (5 marks)', 'OHS stands for Occupational Health and Safety - the planned protection of the health, safety and welfare of people at work by identifying hazards, assessing risks and controlling them (through engineering and administrative controls, PPE, training, health check-ups and emergency plans).
It is important because mines and cement plants are hazardous workplaces. In mines there are blasting accidents, fly rock, falls of rock from faces, slope and dump failures, accidents with heavy machines and vehicles, silica dust causing silicosis, and noise-induced hearing loss. In cement plants there are dust, heat and burns from the kiln and clinker, rotating machinery, work at height, confined spaces such as silos and hoppers, electrical hazards and noise. Good OHS prevents deaths, injuries and occupational diseases; meets the legal duty of the employer; reduces lost time, compensation and repair costs; improves productivity and workers'' morale; and protects the company''s reputation.', null, '[{"point": "OHS = Occupational Health and Safety: protecting the health, safety and welfare of people at work by identifying hazards and controlling risks", "marks": 1.5}, {"point": "Hazards: mining - blasting, falls of rock, slope/ dump failure, machines and vehicles, dust (silicosis), noise; cement plant - dust, heat/ kiln burns, rotating machinery, working at height, confined spaces (silos), noise, electrical", "marks": 2}, {"point": "Importance: prevents accidents, deaths and occupational disease, legal duty, productivity and less downtime/ cost, morale and reputation", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan mining law and policy (MMMA 1995, MMMR, Mineral Development Policy 2017, or the Act and rules now in force): an expert should check the model answer."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mining", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2018-case2', 5, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A promoter wants to set up a new cement plant at Gelephu.

6. How will you plan for the restoration of the plant and mining area after the project life is over? (10 marks)', 'Planning: a closure and restoration plan is prepared at the start of the project, agreed with the authorities and the community, and updated every few years; it states the final land use (forest, farming, recreation, industrial reuse), the work schedule, responsibilities, cost and funding (Environmental Restoration Bond/ closure fund).
Mining area: restoration is done progressively during the mine life; at closure the final benches and pit slopes are made stable (resloped or reduced), pits are backfilled with overburden or made into safe ponds with gentle edges, dumps are reshaped and terraced, drains, check dams and settling ponds are built, stored topsoil is spread and the area is planted with native grasses, shrubs and trees, and dangerous places are fenced and signposted.
Plant area: the plant is decommissioned - machinery and structures dismantled and sold or reused, hazardous materials (fuel, oils, chemicals, any asbestos) removed safely, contaminated soil cleaned up, buildings demolished or handed over for other uses, and the land levelled, drained and revegetated or reused.
Social and follow-up: workers are helped through redeployment, training or compensation; community facilities are handed over; the site is monitored for slope stability, water quality and plant growth for several years and maintained; and a completion report is submitted before the land and bond are released.', null, '[{"point": "Closure plan prepared early and updated: baseline, final land use agreed with stakeholders, schedule, responsibilities, budget; funded (ERB/ closure fund)", "marks": 2.5}, {"point": "Mine: progressive restoration during operation; final slopes stabilised/ resloped, pits backfilled or made into safe water bodies, dumps reshaped, drainage and settling ponds, topsoil and revegetation with native species, fencing", "marks": 3}, {"point": "Plant: decommission and dismantle plant, remove hazardous materials (oil, chemicals, asbestos), clean contaminated soil, demolish or reuse buildings for other industry/ community use, restore land", "marks": 2.5}, {"point": "Social and monitoring: workers'' redeployment/ training, community handover, post-closure monitoring (stability, water, vegetation) and maintenance; report to authorities", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan mining law and policy (MMMA 1995, MMMR, Mineral Development Policy 2017, or the Act and rules now in force): an expert should check the model answer."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Mining", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mining2018-case2', 6, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Ferro-manganese, a ferro alloy used in steel making, is produced mainly from', null, 'Ferro-manganese is made by smelting manganese ore with iron (ore or scrap) and coke in a blast or electric furnace; ferro-silicon uses quartzite, ferro-chrome uses chromite.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'dolomite', false, 1), ('B', 'manganese ore', true, 2), ('C', 'talc', false, 3), ('D', 'gypsum', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Ground limestone (calcium grit) is added to the feed of laying hens mainly to supply', null, 'Egg shells are almost all calcium carbonate, so layers need a rich calcium source such as limestone or shell grit.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'vitamin A', false, 1), ('B', 'protein for muscle growth', false, 2), ('C', 'calcium for egg-shell formation', true, 3), ('D', 'energy for egg laying', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'As the stripping ratio of an open-pit deposit increases, the cost of mining each tonne of ore generally', null, 'More overburden must be removed (and paid for) for every tonne of ore, so the cost per tonne of ore rises; at a high enough ratio the deposit becomes uneconomic.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'becomes zero', false, 1), ('B', 'increases', true, 2), ('C', 'stays the same', false, 3), ('D', 'decreases', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Stone used as aggregate for concrete in a hydropower dam should above all be', null, 'Dam concrete must last for many decades under water and loading, so the aggregate must be strong, durable, clean and not react harmfully with the cement.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'hard, strong, durable and free from harmful (e.g. alkali-reactive) minerals', true, 1), ('B', 'rich in clay and mica', false, 2), ('C', 'highly porous and light', false, 3), ('D', 'soft and easily crushed', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A ground distance of 250 m is shown as 12.5 cm on a mine plan. The scale of the plan is', null, '250 m = 25,000 cm; 25,000/12.5 = 2000, so the scale is 1:2000.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1:200', false, 1), ('B', '1:20,000', false, 2), ('C', '1:2000', true, 3), ('D', '1:2500', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Gypsum is added to cement clinker during grinding mainly to', null, 'Without gypsum the C₃A in clinker reacts with water almost at once (flash set); about 3-5% gypsum slows this so the concrete can be placed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'control (retard) the setting time of the cement', true, 1), ('B', 'act as the main fuel', false, 2), ('C', 'increase the colour of the cement', false, 3), ('D', 'make the cement waterproof', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A settling (sedimentation) pond at a quarry is built mainly to', null, 'Muddy runoff from benches, roads and dumps is held in the pond so the silt settles and cleaner water flows on to streams.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'cool the crusher', false, 1), ('B', 'let suspended silt settle out of the runoff before the water leaves the site', true, 2), ('C', 'supply drinking water to workers', false, 3), ('D', 'store explosives safely', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Allocating a mineral deposit by open competitive bidding (auction) mainly helps the government to', null, 'Bidding against pre-defined, public criteria gives a transparent process and captures more of the deposit''s value for the state (an aim of the Mineral Development Policy 2017).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'give the deposit free to the first applicant', false, 1), ('B', 'avoid any environmental clearance', false, 2), ('C', 'get a fair market value and allocate the deposit transparently', true, 3), ('D', 'stop all mining in the country', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Compared with a hand-held jackhammer, a crawler-mounted drill used in quarries generally', null, 'Crawler (wagon) drills make holes of about 64-115 mm to full bench depth, so fewer holes break more rock per hole than jackhammer holes of about 32-34 mm.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'drills larger-diameter, deeper holes faster, allowing a wider burden and spacing', true, 1), ('B', 'needs no compressed air or power', false, 2), ('C', 'is used only underground', false, 3), ('D', 'drills only holes smaller than 20 mm', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Rotating workers between noisy and quiet tasks so that each worker''s daily noise dose stays within the limit is an example of', null, 'Changing how and how long people work (job rotation, schedules, training) is an administrative control; enclosing a machine would be an engineering control.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'N10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'an engineering control', false, 1), ('B', 'personal protective equipment', false, 2), ('C', 'elimination of the hazard', false, 3), ('D', 'an administrative control', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A quarry has to supply 600 m³ of quartzite (measured in place, bank volume) per day. The swell factor of the broken rock is 1.5 and each tipper carries 10 m³ of loose rock. Answer the following.

a) What is meant by the swell factor? (1 mark)', 'a) When rock is blasted or excavated it breaks into pieces with air spaces between them, so it occupies more volume than in the ground. The swell factor is the ratio of the loose (broken) volume to the bank (in-place) volume of the same material: here 1.5 means 1 m³ in place becomes 1.5 m³ loose (50% swell).', null, '[{"point": "Swell factor = loose volume ÷ bank (in-place) volume; rock increases in volume when broken because of voids", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-mining2018-s5', 1, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'S5a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A quarry has to supply 600 m³ of quartzite (measured in place, bank volume) per day. The swell factor of the broken rock is 1.5 and each tipper carries 10 m³ of loose rock. Answer the following.

b) Calculate the loose volume of rock to be handled per day. (2 marks)', 'b) Loose volume = bank volume × swell factor = 600 × 1.5 = 900 m³ per day.', null, '[{"point": "Loose volume = 600 × 1.5 = 900 m³ per day", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-mining2018-s5', 2, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'S5b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S5b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A quarry has to supply 600 m³ of quartzite (measured in place, bank volume) per day. The swell factor of the broken rock is 1.5 and each tipper carries 10 m³ of loose rock. Answer the following.

c) Calculate the number of tipper loads needed per day, and the number of tippers if each tipper can make 12 trips a day. (2 marks)', 'c) Number of loads = 900 ÷ 10 = 90 tipper loads per day. With 12 trips per tipper a day, tippers needed = 90 ÷ 12 = 7.5, so 8 tippers must be deployed (rounding up; a spare may be kept for breakdowns).', null, '[{"point": "Loads = 900 ÷ 10 = 90 loads per day; tippers = 90 ÷ 12 = 7.5, so 8 tippers", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-mining2018-s5', 3, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'S5c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S5c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S5c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S5c';
commit;

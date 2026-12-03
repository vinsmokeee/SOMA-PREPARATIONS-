-- ME Paper III (Technical, Geology): BCSE 2015, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'geology', 'Geology' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'geology') is null then raise exception 'unknown specialisation geology'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The word “geology” is derived from the Greek words “geo”, meaning (1) _____ and “logos”, meaning (2) _____.', null, 'Geo = Earth and logos = study, discourse or science: geology is the science of the Earth.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '(1) rock, (2) logic', false, 1), ('B', '(1) Earth, (2) science', true, 2), ('C', '(1) rock, (2) perception', false, 3), ('D', '(1) planetary, (2) study', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A short break in time during sediment deposition, or a small change in the sedimentary facies, results in the creation of a/an:', null, 'A short pause in deposition or a small change in sediment produces a bedding plane; an unconformity represents a long gap with erosion.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'unconformity', false, 1), ('B', 'angular unconformity', false, 2), ('C', 'nonconformity', false, 3), ('D', 'bedding plane', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In sedimentary rock types, the term clastic means the same thing as:', null, 'Clastic (detrital) rocks are made of fragments (clasts) of older rocks and minerals.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'biochemical', false, 1), ('B', 'biogenic', false, 2), ('C', 'detrital', true, 3), ('D', 'chemical', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT a mineral commonly produced by evaporation of seawater?', null, 'Limestone is a rock, not a mineral; halite, gypsum and calcite are minerals that precipitate when seawater evaporates.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'limestone', true, 1), ('B', 'gypsum', false, 2), ('C', 'calcite', false, 3), ('D', 'halite', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following correctly describes the process that occurs during lithification?', null, 'Lithification (compaction and cementation) is part of diagenesis, the low-temperature changes that turn sediment into rock.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'diagenesis', true, 1), ('B', 'partial melting', false, 2), ('C', 'metasomatism', false, 3), ('D', 'metamorphism', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The three main classes of rocks are classified by how they formed. (1) _________ rocks form from molten rock. (2)_________ rocks form by surface processes. (3) _________ rocks form from existing rocks that are changed by pressure and temperature.', null, 'Igneous rocks form from molten rock, sedimentary rocks by surface processes and metamorphic rocks by changes under pressure and temperature.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'none of the above combinations', false, 1), ('B', '(1) sedimentary, (2) metamorphic, (3) igneous', false, 2), ('C', '(1) igneous, (2) sedimentary, (3) metamorphic', true, 3), ('D', '(1) igneous, (2) metamorphic, (3) sedimentary', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Molten rock inside the earth is called (1) _____ but on the surface it is called (2) _____.', null, 'Molten rock below the surface is magma; when it erupts onto the surface it is called lava.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '(1) intrusive, (2) magma', false, 1), ('B', '(1) lava, (2) magma', false, 2), ('C', '(1) lava, (2) extrusive', false, 3), ('D', '(1) magma, (2) lava', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The type of magma that contains the most silica is:', null, 'Felsic magma (granite/ rhyolite) has the most silica, about 65-75% SiO2.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'intermediate', false, 1), ('B', 'it depends on the temperature', false, 2), ('C', 'mafic', false, 3), ('D', 'felsic', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following types of lava has the lowest viscosity and therefore flows the fastest and furthest?', null, 'Mafic (basaltic) lava has low silica, high temperature and low viscosity, so it flows fastest and furthest.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'intermediate', false, 1), ('B', 'mafic', true, 2), ('C', 'ultrafelsic', false, 3), ('D', 'intermafic', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What controls the size of crystals that form an igneous rock?', null, 'Slow cooling gives large crystals (phaneritic); fast cooling gives small crystals or glass.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'magma chemistry', false, 1), ('B', 'Bowen’s reaction series', false, 2), ('C', 'rate of cooling', true, 3), ('D', 'types of minerals', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A foliation develops in a metamorphic rock because:', null, 'Foliation forms when differential (directed) stress aligns platy and elongate minerals perpendicular to the main stress.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'this is what defines a metamorphic rock in the first place', false, 1), ('B', 'differential stress causes minerals to align parallel to each other', true, 2), ('C', 'high temperatures during metamorphism always cause minerals to recrystallize with a foliation', false, 3), ('D', 'platy minerals always align with each other during any type of metamorphism', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the lists of metamorphic rocks below, which one shows rocks in the correct order from lowest to highest metamorphic grade for an initially clay-rich rock?', null, 'With rising grade a shale becomes slate, then phyllite, then schist and finally gneiss.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'schist - phyllite - slate - gneiss', false, 1), ('B', 'gneiss - schist - phyllite - slate', false, 2), ('C', 'slate - schist - phyllite - gneiss', false, 3), ('D', 'slate - phyllite - schist - gneiss', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Metamorphism of limestone produces:', null, 'Limestone (calcite) recrystallises to marble.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'granulite', false, 1), ('B', 'marble', true, 2), ('C', 'hornfels', false, 3), ('D', 'quartzite', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The main driving force behind mass wasting is:', null, 'Gravity is the driving force of all mass wasting; water and other factors only help.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'wind', false, 1), ('B', 'human activity', false, 2), ('C', 'gravity', true, 3), ('D', 'ice', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The steepest slope that can be produced by a pile of unconsolidated sediment is called the:', null, 'The angle of repose is the steepest angle at which loose material stays stable.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'angle of repose', true, 1), ('B', 'angle of cohesion', false, 2), ('C', 'angle of mass wasting', false, 3), ('D', 'angle of concern', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The type of landslide that involves slow sliding of sediment above a concave slip surface is called:', null, 'A slump is a rotational slide that moves slowly on a concave-up (curved) slip surface.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a mudflow', false, 1), ('B', 'a slump', true, 2), ('C', 'a rock slide', false, 3), ('D', 'a debris avalanche', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A rock with a density that is five times greater than the density of water would have a density of:', null, 'Water has a density of 1 g/cm3, so five times greater is 5 g/cm3 (kg and lbs are units of mass).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '500 lbs', false, 1), ('B', 'water has no density', false, 2), ('C', '5 kg', false, 3), ('D', '5 g/cm3', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The lithosphere is made up of:', null, 'The lithosphere is the rigid outer layer: the crust plus the uppermost mantle.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the highest density rocks of all the Earth''s internal layers', false, 1), ('B', 'the crust and the uppermost part of the mantle', true, 2), ('C', 'solid rock that behaves in a soft, plastic manner', false, 3), ('D', 'continental crust and oceanic crust only', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The three primary types of tectonic plate boundaries are:', null, 'Plate boundaries are divergent, convergent and transform.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'seismic, volcanic, and sub ducting', false, 1), ('B', 'active, passive, and extinct', false, 2), ('C', 'divergent, convergent and transform', true, 3), ('D', 'normal, reverse, and strike-slip', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In an atom, the particles with negative, positive, and neutral charges (in that order) are:', null, 'Electrons are negative, protons positive and neutrons neutral.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'electrons, protons, neutrons', true, 1), ('B', 'neutrons, electrons, protons', false, 2), ('C', 'protons, electrons, neutrons', false, 3), ('D', 'positrons, negatrons, muons', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If all minerals MUST be inorganically formed, which of the following substances cannot possibly be a mineral?', null, 'Coal is formed from plant remains (organic), so it cannot be a mineral under this definition; ice, mica and quartz are inorganic.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'quartz', false, 1), ('B', 'ice', false, 2), ('C', 'coal', true, 3), ('D', 'mica', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What type of chemical weathering is analogous to rusting, causing the iron in rocks to turn reddish?', null, 'Oxidation of iron in minerals forms reddish iron oxides, like rust.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'oxidation', true, 1), ('B', 'exhumation', false, 2), ('C', 'dissolution', false, 3), ('D', 'hydrolysis reactions', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An example of a trace fossil:', null, 'A trace fossil records the activity of an organism (footprint, burrow, track); a leaf imprint, shells and bones are body fossils.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'leaf imprint', false, 1), ('B', 'fossilized bird bones', false, 2), ('C', 'fossils of marine organism shells', false, 3), ('D', 'dinosaur footprint', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following metamorphic rocks is most likely to be produced by intermediate-grade metamorphism of shale?', null, 'Intermediate-grade metamorphism of shale produces schist; slate is low grade and gneiss high grade; quartzite comes from sandstone.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'schist', true, 1), ('B', 'quartzite', false, 2), ('C', 'slate', false, 3), ('D', 'gneiss', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For rocks that are being deformed inside the crust, as the temperature increases:', null, 'Rising temperature makes rocks less brittle and more ductile.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the rocks get less brittle', true, 1), ('B', 'the rocks get more brittle', false, 2), ('C', 'the rocks get less ductile', false, 3), ('D', 'the strain rate increases', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The southernmost part of Bhutan is occupied by rocks of:', null, 'The southernmost belt of Bhutan is the Siwalik Group (Sub-Himalaya), south of the Main Boundary Thrust.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Buxa Group of Rocks', false, 1), ('B', 'Siwalik Formation', true, 2), ('C', 'Shumar Formations', false, 3), ('D', 'Surey Gneissic complex', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The largest Cement plant in Bhutan is located in:', null, 'Dungsam Cement at Nganglam, Pemagatshel Dzongkhag, is the largest cement plant in Bhutan (about 1.36 Mt a year).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chukha Dzongkhag', false, 1), ('B', 'Punakha Dzongkhag', false, 2), ('C', 'Pemagatshel Dzongkhag', true, 3), ('D', 'Samtse Dzongkhag', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'There are a number of ferro-silicon plants in Bhutan, mostly clustered in Pasakha Industrial Estate, Phuentsholing Dungkhag, Chukha Dzongkhag, and one ferro-silicon plant is located in Motanga, Samdrup Jongkhar Dzongkhag. What is the main raw material for ferro-silicon, and in which geological formation in Bhutan is this material found?', 'The main raw material for ferro-silicon is quartzite - a hard, high-purity silica rock (SiO2 above about 97-98%, with low iron oxide, alumina and phosphorus). In the ferro-silicon plants the quartzite is smelted in submerged-arc furnaces with a carbon reductant (coal, coke or charcoal) and a source of iron (steel scrap or mill scale) to give an alloy of iron and silicon.
In Bhutan good quartzite occurs in the Lesser Himalayan Sequence of the southern foothills. The main source is the Shumar Formation of the Daling-Shumar Group, which is made largely of thick quartzite with phyllite (well exposed in eastern Bhutan, for example around Samdrup Jongkhar, which supplies the Motanga plant). Quartzite bands of the Baxa Group (Phuntsholing Formation) in south-western Bhutan, with captive quarries in Chukha Dzongkhag such as Pakchina, supply the Pasakha plants.', null, '[{"point": "Main raw material: quartzite (high-purity silica, SiO2 above about 97-98%, low Fe2O3, Al2O3, P), smelted with a reductant (coal/ coke, charcoal) and iron (steel scrap/ mill scale) in a submerged arc furnace", "marks": 2.5}, {"point": "Host: quartzite of the Lesser Himalayan Sequence - mainly the Shumar Formation of the Daling-Shumar Group (e.g. eastern Bhutan, Samdrup Jongkhar), and quartzite bands of the Baxa Group (Phuntsholing Formation) in the south-west (e.g. quarries in Chukha such as Pakchina); answers naming the Shumar/ Lesser Himalayan quartzites accepted", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific geology written from general and web knowledge - a geologist must confirm it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
Our country Bhutan is blessed with huge deposits of dolomite. The mineral dolomite is used as raw material for the production of magnesium metal, for making dolomite bricks and as a soil conditioner in tea gardens. The Department of Geology and Mines has a plan to explore dolomite deposits region-wise. You are assigned as the principal prospector for dolomite deposits in southern Bhutan. Write a geological exploration report of the dolomite deposit in the Samtse area. Your report should contain: Introduction, Physiography, Flora and Fauna, Previous Work, Regional Geology and Geology of the Deposit Area.

Report section 1: Introduction (background and need for exploration, aim and objectives, location and accessibility of the Samtse dolomite area). (8 marks)', 'Background: dolomite (CaMg(CO3)2) is an important industrial mineral. It is used to make magnesium metal, refractory (dolomite) bricks for furnaces, as a flux in iron, steel and ferro-alloy making, in glass, and in agriculture as a soil conditioner and liming material in tea gardens and acid soils. Dolomite is one of Bhutan''s main mineral exports, and the Department of Geology and Mines (DGM) is exploring deposits region by region so that they can be allotted and used wisely.
Aim: to find and evaluate the dolomite deposits of the Samtse area. Objectives: (1) map and delineate the dolomite bands and their contacts; (2) sample and analyse them to establish the grade (pure dolomite has about 30.4% CaO and 21.7% MgO; industry needs low silica, iron and alumina); (3) estimate thickness, strike length and possible reserve; (4) note environmental and social constraints; and (5) recommend whether detailed exploration is justified.
Location and accessibility: the area lies in Samtse Dzongkhag in south-western Bhutan, along the border with West Bengal, India, and is covered by the relevant Survey of Bhutan toposheets (with coordinates of the block given in the report). It is reached by road from Samtse town and Phuentsholing; the nearest railheads are in India, which matters for transporting the mineral.', null, '[{"point": "Background: dolomite CaMg(CO3)2 - uses (magnesium metal, refractory bricks, flux for steel and ferro-alloys, glass, soil conditioner/ liming in tea gardens, fertiliser); Bhutan''s main mineral export; DGM region-wise programme", "marks": 3}, {"point": "Aim and objectives: locate and delineate dolomite bands, establish grade (CaO, MgO about 30/ 21%, low SiO2, Fe2O3, Al2O3), thickness, strike length and possible reserve; recommend further work", "marks": 3}, {"point": "Location and access: Samtse Dzongkhag, south-western Bhutan, bordering West Bengal; coordinates/ toposheet, road head, nearest town and rail head in India", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific geology written from general and web knowledge - a geologist must confirm it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geology2015-case1', 1, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
Our country Bhutan is blessed with huge deposits of dolomite. The mineral dolomite is used as raw material for the production of magnesium metal, for making dolomite bricks and as a soil conditioner in tea gardens. The Department of Geology and Mines has a plan to explore dolomite deposits region-wise. You are assigned as the principal prospector for dolomite deposits in southern Bhutan. Write a geological exploration report of the dolomite deposit in the Samtse area. Your report should contain: Introduction, Physiography, Flora and Fauna, Previous Work, Regional Geology and Geology of the Deposit Area.

Report section 2: Physiography (topography, drainage and climate). (7 marks)', 'Topography: the area forms the first foothills of the Himalaya, rising abruptly from the Indian plains (about 200 m) to ridges of roughly 1,000-2,000 m. Slopes are steep and dissected by narrow V-shaped valleys, and landslides and debris flows are common in the monsoon.
Drainage: streams and rivers flow south (such as the Amochhu/ Torsa and smaller local streams) and leave the hills onto the plains in wide, braided channels; they are flashy, with sudden floods in the monsoon and low flow in winter. The drainage pattern is mostly dendritic, partly controlled by the east-west strike of the rocks.
Climate: subtropical, hot and humid, with very heavy south-west monsoon rainfall from June to September and a cool, dry winter. Field work is best from October to April.', null, '[{"point": "Topography: southern foothills rising steeply from the plains (about 200 m) to ridges of 1,000-2,000 m, steep slopes, narrow valleys, landslide-prone", "marks": 3}, {"point": "Drainage: south-flowing rivers and streams (e.g. Amochhu/ Torsa, Dhamdum and other streams) to the plains, flashy monsoon flow, braided channels at the foothills", "marks": 2}, {"point": "Climate: subtropical, hot and humid, very heavy south-west monsoon rain (June-September), dry cool winter - field season October-April", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific geology written from general and web knowledge - a geologist must confirm it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geology2015-case1', 2, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
Our country Bhutan is blessed with huge deposits of dolomite. The mineral dolomite is used as raw material for the production of magnesium metal, for making dolomite bricks and as a soil conditioner in tea gardens. The Department of Geology and Mines has a plan to explore dolomite deposits region-wise. You are assigned as the principal prospector for dolomite deposits in southern Bhutan. Write a geological exploration report of the dolomite deposit in the Samtse area. Your report should contain: Introduction, Physiography, Flora and Fauna, Previous Work, Regional Geology and Geology of the Deposit Area.

Report section 3: Flora and fauna. (5 marks)', 'Flora: the area is covered by subtropical broadleaved forest with sal (Shorea robusta), Schima wallichii, Terminalia, Bombax ceiba, Duabanga grandiflora and Lagerstroemia, with bamboo, cane and climbers, riverine forest along streams and secondary scrub near villages; tea gardens and farmland lie nearby on the plains.
Fauna: Asian elephant, gaur, sambar and barking deer, wild pig, leopard, primates, many birds including hornbills, and reptiles such as pythons and monitor lizards. The area is part of wildlife movement routes between Bhutan and India, so exploration and any later mining must avoid sensitive habitats and reduce disturbance.', null, '[{"point": "Flora: subtropical broadleaved forest - sal (Shorea robusta), Schima, Terminalia, Bombax, Duabanga, bamboo, cane; riverine and secondary forest, tea gardens and farms nearby", "marks": 2.5}, {"point": "Fauna: elephant, gaur, deer, wild pig, leopard, primates, hornbills and many birds, reptiles; nearby protected areas/ corridors and human-wildlife conflict; impacts to consider in exploration", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific geology written from general and web knowledge - a geologist must confirm it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geology2015-case1', 3, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
Our country Bhutan is blessed with huge deposits of dolomite. The mineral dolomite is used as raw material for the production of magnesium metal, for making dolomite bricks and as a soil conditioner in tea gardens. The Department of Geology and Mines has a plan to explore dolomite deposits region-wise. You are assigned as the principal prospector for dolomite deposits in southern Bhutan. Write a geological exploration report of the dolomite deposit in the Samtse area. Your report should contain: Introduction, Physiography, Flora and Fauna, Previous Work, Regional Geology and Geology of the Deposit Area.

Report section 4: Previous work. (7 marks)', 'Regional geological work in the southern foothills began with the Geological Survey of India (GSI) in the 1960s and 1970s, followed by Augusto Gansser''s ''Geology of the Bhutan Himalaya'' (1983), Bhargava''s stratigraphy of Bhutan (1995) and modern mapping of the Lesser Himalaya (for example McQuarrie et al. 2008 and the geological map of Long et al. 2011), together with DGM regional mapping reports.
Mineral investigations: GSI and later DGM explored the dolomite belt of Samtse in the 1970s and afterwards, including mapping, trenching and drilling of some blocks and reserve estimates, and several dolomite mines have operated in the dzongkhag. These reports give useful geology and grade data.
Gaps: much of the earlier data is old or at small scale, and the grade, extent and reserves of other parts of the belt are not known; this exploration fills that gap. (All works are cited in a reference list.)', null, '[{"point": "Regional mapping: Geological Survey of India (GSI) work in the southern foothills from the 1960s-70s, Gansser (1983) Geology of the Bhutan Himalaya; later DGM and international mapping (e.g. Bhargava 1995, McQuarrie et al. 2008, Long et al. 2011 geological map)", "marks": 3}, {"point": "Mineral work: earlier dolomite/ limestone investigations and exploration in Samtse (e.g. GSI exploration of dolomite blocks in the 1970s with drilling and reserves), existing leases and mines; DGM reports", "marks": 2}, {"point": "Gaps: old data, small scale, grades and reserves for new blocks unknown - why this work is needed; references cited properly", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific geology written from general and web knowledge - a geologist must confirm it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geology2015-case1', 4, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
Our country Bhutan is blessed with huge deposits of dolomite. The mineral dolomite is used as raw material for the production of magnesium metal, for making dolomite bricks and as a soil conditioner in tea gardens. The Department of Geology and Mines has a plan to explore dolomite deposits region-wise. You are assigned as the principal prospector for dolomite deposits in southern Bhutan. Write a geological exploration report of the dolomite deposit in the Samtse area. Your report should contain: Introduction, Physiography, Flora and Fauna, Previous Work, Regional Geology and Geology of the Deposit Area.

Report section 5: Regional geology. (10 marks)', 'Bhutan is divided from south to north into the Sub-Himalaya (Siwalik Group), the Lesser Himalayan Sequence, the Greater Himalayan Sequence and the Tethyan Himalaya, separated by the Main Frontal Thrust, Main Boundary Thrust (MBT), Main Central Thrust and South Tibetan Detachment. The Samtse area lies in the Lesser Himalaya just north of the MBT; the Siwaliks are narrow or missing along parts of this front.
The Lesser Himalayan rocks of Samtse belong mainly to the Baxa Group of Proterozoic to Cambrian age: the Phuntsholing Formation (phyllite, quartzite and limestone), the Manas Formation (thick dolomite with quartzite and phyllite - the main dolomite host in Bhutan) and the Pangsari Formation (phyllite and dolomite, with talc). Further north the Daling-Shumar Group (quartzite, phyllite and schist) is thrust over the Baxa Group along the Shumar Thrust; Gondwana rocks occur locally along the thrust front.
Structure: the rocks strike roughly east-west, dip north and are stacked in thrust sheets and folds, so the same dolomite band may be repeated. Metamorphism is low grade (greenschist facies), so the dolomite is recrystallised but keeps its composition.', null, '[{"point": "Tectonic zones of Bhutan from south: Siwalik Group (Sub-Himalaya) - MBT - Lesser Himalayan Sequence - MCT - Greater Himalaya - STD - Tethyan; Samtse lies in the Lesser Himalaya just north of the MBT (Siwaliks thin/ absent in parts of Samtse)", "marks": 4}, {"point": "Lesser Himalayan units: Baxa Group (Phuntsholing Formation - phyllite, quartzite, limestone; Manas Formation - dolomite, quartzite; Pangsari Formation - phyllite, dolomite, talc) overlain along the Shumar Thrust by the Daling-Shumar Group (quartzite, phyllite, schist); Gondwana/ Diuri rocks locally", "marks": 4}, {"point": "Structure and metamorphism: north-dipping thrust sheets, east-west strike, folding, low-grade (greenschist) metamorphism; dolomite bands repeated by thrusts", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific geology written from general and web knowledge - a geologist must confirm it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geology2015-case1', 5, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
Our country Bhutan is blessed with huge deposits of dolomite. The mineral dolomite is used as raw material for the production of magnesium metal, for making dolomite bricks and as a soil conditioner in tea gardens. The Department of Geology and Mines has a plan to explore dolomite deposits region-wise. You are assigned as the principal prospector for dolomite deposits in southern Bhutan. Write a geological exploration report of the dolomite deposit in the Samtse area. Your report should contain: Introduction, Physiography, Flora and Fauna, Previous Work, Regional Geology and Geology of the Deposit Area.

Report section 6: Geology of the deposit area (rock units, structure, dolomite bands, grade and possible reserve; conclusion and recommendations). (13 marks)', 'Local geology: the deposit area exposes a north-dipping succession of the Baxa Group, with phyllite and quartzite in the footwall, the dolomite of the Manas Formation, and phyllite and quartzite above. The dolomite is light grey to white, massive to thickly bedded, fine to medium grained, with thin siliceous or cherty layers and phyllite partings in places; it fizzes only weakly, and only when powdered, with cold dilute HCl, which distinguishes it from limestone.
Structure: the beds strike about east-west and dip moderately north (attitudes measured at each outcrop), with minor folds, joints and small faults; a thrust may repeat the band. Mapping gives the true thickness (for example 80-150 m) and strike length (for example 2-3 km) of the dolomite, shown on a geological map with legend, scale, north arrow, sample locations and a cross-section.
Sampling and grade: channel and grab samples across the band are analysed for CaO, MgO, SiO2, Al2O3, Fe2O3 and loss on ignition. Pure dolomite contains about 30.4% CaO, 21.7% MgO and 47.7% CO2; samples with MgO above about 19-20% and low silica and iron suit refractory, flux and glass use, and lower grades suit agricultural lime.
Possible reserve: strike length x depth considered x thickness x specific gravity (about 2.85). Example: 2,000 m x 100 m x 100 m x 2.85 = about 57 million t (possible category).
Conclusions and recommendations: if the grade and size are good, carry out detailed large-scale mapping, trenching and diamond drilling to prove the reserve, followed by an EIA, a mining plan with safeguards for forests, wildlife, streams and communities, and allocation of the deposit.', null, '[{"point": "Local succession and map: phyllite, quartzite and dolomite of the Baxa Group (Manas Formation); dolomite description (grey to white, massive to bedded, fine to medium grained, cherty/ siliceous layers, fizzes only in powdered form with dilute HCl)", "marks": 4}, {"point": "Structure: strike, dip (attitude), folds, faults/ thrusts, joints; thickness and strike length of dolomite bands; contacts with phyllite/ quartzite; map and cross-section", "marks": 3}, {"point": "Sampling and grade: channel/ grab samples, CaO, MgO, SiO2, Al2O3, Fe2O3, LOI; compare with grades for refractory, flux, glass, agriculture", "marks": 3}, {"point": "Possible reserve = strike length x depth considered x thickness x SG (about 2.85); conclusions and recommendations (detailed mapping, trenching, drilling, EIA, mining plan)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 13,
    1404, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific geology written from general and web knowledge - a geologist must confirm it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geology2015-case1', 6, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.0, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
Bhutan also has large gypsum deposits in the Khothakpa area, Pemagatshel Dzongkhag. You have been assigned to take up the geological exploration work of the gypsum deposit. Write an interim geological report on the gypsum deposit. The contents of the report should be as follows: Introduction, The Gypsum Occurrence, Uses of Gypsum, Methodology and Objectives, Mapping and Geology of the Area.

Report section 1: Introduction (background, location and accessibility, physiography and climate of the Khothakpa area). (8 marks)', 'Background: gypsum (hydrated calcium sulphate, CaSO4·2H2O) is an important industrial mineral. Bhutan''s main gypsum deposit is at Khothakpa in Shumar Gewog, Pemagatshel Dzongkhag, first identified by the Geological Survey of India in the 1980s. It supplies cement plants in Bhutan and India and has been mined for many years; this interim report presents the progress of exploration to establish the extent, grade and reserve of the deposit.
Location and accessibility: Khothakpa lies in Pemagatshel Dzongkhag, south-eastern Bhutan, reached by road from Pemagatshel and Nganglam and connected south to Samdrup Jongkhar and the railheads in Assam, India. The block is located on the relevant Survey of Bhutan toposheet with its coordinates.
Physiography and climate: the area is hilly, with steep slopes and narrow valleys drained by south-flowing streams; the climate is subtropical to warm temperate with heavy monsoon rain from June to September and a dry winter, the main field season. Slopes are landslide-prone, and villages and farmland lie close to the deposit.', null, '[{"point": "Background: gypsum CaSO4.2H2O, Bhutan''s main gypsum deposit at Khothakpa, Shumar Gewog, Pemagatshel; first found by GSI in the 1980s; demand from cement industry in Bhutan and India; need for interim evaluation", "marks": 3}, {"point": "Location and access: eastern Bhutan, Pemagatshel Dzongkhag, road link to Nganglam/ Samdrup Jongkhar and Indian railheads; toposheet and coordinates", "marks": 2.5}, {"point": "Physiography and climate: steep subtropical-warm temperate hills, south-flowing streams, heavy monsoon, landslide-prone; vegetation and settlements nearby", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific geology written from general and web knowledge - a geologist must confirm it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geology2015-case2', 1, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
Bhutan also has large gypsum deposits in the Khothakpa area, Pemagatshel Dzongkhag. You have been assigned to take up the geological exploration work of the gypsum deposit. Write an interim geological report on the gypsum deposit. The contents of the report should be as follows: Introduction, The Gypsum Occurrence, Uses of Gypsum, Methodology and Objectives, Mapping and Geology of the Area.

Report section 2: The gypsum occurrence. (10 marks)', 'Mineralogy: gypsum occurs as massive, fine-grained white to grey rock (alabaster), with veins of fibrous satin spar and clear selenite crystals; at depth it may pass into anhydrite (CaSO4). It is soft (hardness 2, scratched by a fingernail) with a specific gravity of about 2.3. Impurities are clay, carbonate (dolomite, calcite) and quartz.
Mode of occurrence: the gypsum forms large lens-shaped bodies and bands within the Lesser Himalayan metasedimentary sequence, associated with carbonate rocks and phyllite. It is an evaporite: calcium sulphate was precipitated when seawater evaporated in a restricted basin, later buried (as anhydrite), and then hydrated back to gypsum near the surface. Himalayan thrusting and folding have deformed, thickened and remobilised the gypsum bodies, so their shapes are irregular.
Size and grade: earlier GSI work reported a proven reserve of about 26 million t, and part of the deposit has been mined. The present work records the dimensions (strike length, width, thickness) and purity (CaSO4·2H2O content, SO3, insolubles) of the bodies.', null, '[{"point": "Mineralogy and forms: gypsum (selenite, satin spar, alabaster/ massive), anhydrite at depth; white to grey, soft (hardness 2), SG 2.3; impurities clay, carbonate, quartz", "marks": 3}, {"point": "Mode of occurrence: lensoid bodies/ bands within Lesser Himalayan metasediments (carbonate rocks and phyllite), deformed by thrusting and folding; evaporite origin (evaporation of restricted marine basin) with later hydration of anhydrite and remobilisation", "marks": 4}, {"point": "Size and grade so far: extent, thickness, purity (CaSO4.2H2O %, SO3), previous reserve estimate (about 26 Mt proven by GSI); parts mined", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific geology written from general and web knowledge - a geologist must confirm it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geology2015-case2', 2, null, null, (select id from public.specialisations where code = 'geology'), null)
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
  values ('ME', 'passage', 'CASE 2
Bhutan also has large gypsum deposits in the Khothakpa area, Pemagatshel Dzongkhag. You have been assigned to take up the geological exploration work of the gypsum deposit. Write an interim geological report on the gypsum deposit. The contents of the report should be as follows: Introduction, The Gypsum Occurrence, Uses of Gypsum, Methodology and Objectives, Mapping and Geology of the Area.

Report section 3: Uses of gypsum. (8 marks)', '1. Cement: the main use - about 3-5% of gypsum is ground with cement clinker to control the setting time; the cement plants in Bhutan and India depend on it.
2. Plaster and building products: heating gypsum to about 150°C gives plaster of Paris, used for building plaster, false ceilings and gypsum boards, moulds, sculpture and medical casts.
3. Agriculture: gypsum is used to reclaim sodic (alkaline) soils, to improve soil structure and as a source of calcium and sulphur for crops such as groundnut, oilseeds and tea; it is also used in making some fertilisers.
4. Other uses: filler and whitener in paper, paint and plastics, in food and pharmaceuticals, in blackboard chalk and as a flux. Economically, gypsum brings export earnings, royalties and local jobs.', null, '[{"point": "Cement: 3-5% ground with clinker to control setting (main use, Bhutan and Indian cement plants)", "marks": 2}, {"point": "Plaster of Paris (calcined gypsum) and gypsum boards/ wallboard, building plasters, moulds, medical casts", "marks": 2}, {"point": "Agriculture: soil amendment for sodic/ alkaline soils, source of calcium and sulphur, groundnut and tea; fertiliser industry (ammonium sulphate)", "marks": 2}, {"point": "Others: filler in paper, paint, plastics, food and pharmaceuticals; chalk; economic benefit - export, revenue, jobs", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific geology written from general and web knowledge - a geologist must confirm it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geology2015-case2', 3, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
Bhutan also has large gypsum deposits in the Khothakpa area, Pemagatshel Dzongkhag. You have been assigned to take up the geological exploration work of the gypsum deposit. Write an interim geological report on the gypsum deposit. The contents of the report should be as follows: Introduction, The Gypsum Occurrence, Uses of Gypsum, Methodology and Objectives, Mapping and Geology of the Area.

Report section 4: Methodology and objectives. (10 marks)', 'Objectives: (1) map and delineate the gypsum bodies and their host rocks; (2) determine the grade, thickness and extent of the gypsum; (3) estimate possible and probable reserves; (4) describe mining conditions (overburden, slope stability, water) and environmental and social constraints; and (5) recommend further exploration or mine development.
Methodology: desk study of earlier GSI and DGM reports, geological maps and satellite images; a topographic survey with total station or DGPS to make a large-scale base map; detailed geological mapping at 1:5,000 to 1:2,000 along traverses across the strike, recording rock types, contacts and structures (strike/ dip, folds, faults, joints); pits and trenches to expose concealed contacts; systematic channel and grab sampling; and diamond drilling at selected sections to test the depth extent.
Laboratory work and analysis: chemical analysis for CaSO4·2H2O (or SO3), CaO, MgO, acid insolubles and chloride; XRD and thin sections to identify gypsum, anhydrite and impurities; specific gravity tests; quality control with duplicates and standards. Data are compiled into maps and cross-sections, and reserves are estimated by the cross-sectional method.', null, '[{"point": "Objectives: delineate gypsum bodies and host rocks; establish grade, thickness, extent; estimate reserves (possible/ probable); assess mining conditions and environmental/ social issues; recommend further work", "marks": 4}, {"point": "Methods: desk study (previous GSI/ DGM reports, maps, imagery); topographic survey (total station/ DGPS); geological mapping at 1:5,000-1:2,000 with traverses across strike; pitting and trenching; channel/ grab sampling; drilling (diamond core) where needed", "marks": 4}, {"point": "Laboratory: chemical analysis (CaSO4.2H2O/ SO3, CaO, insolubles, MgO, Cl), XRD/ petrography, SG; QA/QC; data compilation and reserve estimation by cross-section method", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific geology written from general and web knowledge - a geologist must confirm it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geology2015-case2', 4, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
Bhutan also has large gypsum deposits in the Khothakpa area, Pemagatshel Dzongkhag. You have been assigned to take up the geological exploration work of the gypsum deposit. Write an interim geological report on the gypsum deposit. The contents of the report should be as follows: Introduction, The Gypsum Occurrence, Uses of Gypsum, Methodology and Objectives, Mapping and Geology of the Area.

Report section 5: Mapping and geology of the area (regional and local geology, structure, results, map, conclusions and recommendations). (14 marks)', 'Regional geology: Khothakpa lies in the Lesser Himalayan Sequence of eastern Bhutan, north of the Main Boundary Thrust (with the Siwaliks to the south) and below the higher thrust sheets. The Lesser Himalayan rocks here are low-grade metasediments of the Daling-Shumar and Baxa groups - quartzite, phyllite and carbonate rocks (dolomite and limestone) - stacked in north-dipping thrust sheets and folded.
Local geology and structure: mapping shows gypsum bodies enclosed in and interbanded with carbonate rocks and phyllite, with quartzite nearby. The bodies are lens-shaped, strike roughly east-west with northerly dips, and are folded and cut by faults; the gypsum near the surface may show solution cavities and collapse features because gypsum dissolves in water. Contacts were traced with pits and trenches. The geological map (title, scale, north arrow, grid, legend) shows the rock units, gypsum bodies, strike/ dip symbols, faults, pits, trenches, sample points and section lines, with cross-sections.
Results: each body''s length, width and thickness and its average purity are tabulated; the reserve on each section = area of gypsum x zone of influence x specific gravity (about 2.3), summed over sections. Example: a section area of 5,000 m2 x 100 m x 2.3 = 1.15 million t.
Conclusions and recommendations: the interim results confirm the continuity of the gypsum bodies; recommend diamond drilling to test depth and the gypsum-anhydrite transition, closer sampling of high-grade zones, geotechnical study of slopes and drainage (gypsum is soluble and weak), an EIA with attention to land, water sources, dust and nearby villages, and a mining plan with progressive reclamation.', null, '[{"point": "Regional geology: Lesser Himalayan Sequence of eastern Bhutan between the MBT (Siwaliks to the south) and the Shumar/ Main Central thrusts; Daling-Shumar and Baxa Group rocks (quartzite, phyllite, dolomite/ limestone); low-grade metamorphism", "marks": 4}, {"point": "Local geology and structure: gypsum bodies with associated dolomite/ limestone, phyllite and quartzite; attitude, folding, faults, solution cavities/ karst; contacts traced by pits and trenches; geological map with legend, scale, north arrow, samples, section lines and cross-sections", "marks": 5}, {"point": "Results: dimensions and grade of bodies, reserve = area of section x zone of influence x SG (about 2.3); interim conclusions", "marks": 3}, {"point": "Recommendations: further drilling at depth (anhydrite), detailed exploration, slope stability and drainage, EIA, community concerns (land, water, dust), mine plan", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 14,
    1512, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific geology written from general and web knowledge - a geologist must confirm it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Geology", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geology2015-case2', 5, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.5, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In gneiss, the alternating light (quartz-feldspar) and dark (biotite-hornblende) mineral layers are called:', null, 'Gneissic banding (gneissosity) is the coarse compositional layering of high-grade metamorphic rocks; slaty cleavage is low grade, and cross- and graded bedding are sedimentary structures.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Graded bedding', false, 1), ('B', 'Cross-bedding', false, 2), ('C', 'Slaty cleavage', false, 3), ('D', 'Gneissic banding', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on cement.

a) Name the main raw materials used to make ordinary Portland cement and state the role of each. (3 marks)', 'a) Ordinary Portland cement is made by heating a raw mix in a kiln at about 1,450°C to form clinker, which is then ground with gypsum.
- Limestone (calcium carbonate) is the main raw material, about three-quarters of the mix; it supplies the lime (CaO) that forms the calcium silicates which give cement its strength.
- Clay, shale or other argillaceous rock supplies silica, alumina and iron oxide, which combine with lime in the kiln.
- Correctives such as iron ore or laterite, sand or bauxite are added to adjust the chemistry of the mix.
- Gypsum (about 3-5%) is ground with the clinker to slow down the setting of the cement (it controls the flash set of tricalcium aluminate).
- Coal or other fuel heats the kiln (and its ash becomes part of the clinker).', null, '[{"point": "Limestone (CaCO3, main source of lime, about 75-80% of the raw mix); clay/ shale or other argillaceous material (silica, alumina, iron oxide); correctives such as iron ore/ laterite, sand or bauxite; gypsum ground with the clinker (about 3-5%) to control setting time; coal or other fuel for the kiln", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-geology2015-s2', 1, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on cement.

b) Why must the magnesium oxide (MgO) content of cement-grade limestone be kept low? (2 marks)', 'b) Magnesium in limestone ends up as free magnesium oxide (periclase) in the clinker. Periclase reacts with water very slowly, long after the concrete has hardened, and expands as it forms magnesium hydroxide; this causes cracking and loss of strength (unsoundness). Cement standards therefore limit MgO (about 4-6% in the cement), so cement-grade limestone must have low MgO, and dolomite or dolomitic limestone is avoided or carefully blended.', null, '[{"point": "MgO above about 4-5% in the clinker forms free periclase that hydrates slowly and expands after the concrete has set, causing cracking (unsoundness); standards limit MgO, so dolomitic limestone is avoided or blended", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-geology2015-s2', 2, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on mine closure.

a) Why should every mine have a mine closure plan before mining starts? (2 marks)', 'a) A mine closure plan sets out, before mining starts, how the site will be left when mining ends. It is needed because: it makes sure the land is left safe, physically stable and usable (for forest, grazing or farming) and not as a hazard of open pits, unstable dumps and polluted water; it allows the cost of closure to be estimated and secured through a bond or closure fund, so the public does not pay; it lets reclamation be done progressively during mining, which is cheaper and more effective; and it is a requirement of the environmental clearance and mining law and builds trust with nearby communities.', null, '[{"point": "Ensures the land is left safe, stable and usable; costs are planned and funded (closure bond/ fund) instead of left to government; reduces long-term pollution and hazards; required by law and the environmental clearance; community expectations met", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-geology2015-s4', 1, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on mine closure.

b) Describe the main steps in reclaiming an open-cast (quarry) mine on a hill slope after mining ends. (3 marks)', 'b) Main steps in reclaiming a hillside quarry: (1) remove machinery, sheds and waste and make the site safe (fence or fill dangerous faces); (2) re-shape benches, pit faces and overburden dumps to stable slopes, and build drainage - catch drains, check dams and settling ponds - so that runoff does not erode the slope or carry silt to streams; (3) spread the topsoil that was stored at the start of mining; (4) revegetate with native grasses, shrubs and trees, using bioengineering (brush layers, wattles, jute mats) on steep slopes; and (5) monitor slope stability, water quality and plant survival for several years, repair failures, and hand the land over for the agreed use.', null, '[{"point": "Make safe and stable: remove plant and structures, re-grade benches and dumps to stable slopes, drainage (catch drains, check dams, settling ponds); spread stored topsoil; revegetate with native grasses, shrubs and trees (bioengineering); monitor slope stability, water quality and plant survival; hand over for agreed land use", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-geology2015-s4', 2, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
commit;

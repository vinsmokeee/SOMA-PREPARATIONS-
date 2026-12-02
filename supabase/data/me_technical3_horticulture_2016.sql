-- ME Paper III (Technical, Horticulture): BCSE 2016, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'horticulture', 'Horticulture' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'horticulture') is null then raise exception 'unknown specialisation horticulture'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Polymerase chain reaction is a laboratory technique used in molecular biology to', null, 'PCR amplifies (makes millions of copies of) a chosen segment of DNA through repeated cycles of denaturation, primer annealing and extension.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'make cell undergo mitosis.', false, 1), ('B', 'make multiple copies of a segment of DNA.', true, 2), ('C', 'make cell under meiosis.', false, 3), ('D', 'make DNA bigger.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Plants go through two primary kinds of cycles. One of these is the seasonal cycle in which plants respond to the environment such as through spring, summer, autumn and winter, or through wet-dry periods. What is it called?', null, 'Phenology is the study of seasonal, recurring plant events (bud break, flowering, fruiting, leaf fall) in response to climate.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Competence', false, 1), ('B', 'Phenology', true, 2), ('C', 'Ontogeny', false, 3), ('D', 'Determinism', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The scientific name of Quinoa is', null, 'Quinoa is Chenopodium quinoa; Chenopodium album is fat hen/ lamb''s quarters and Amaranthus retroflexus is pigweed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chenopodium album', false, 1), ('B', 'Brassica quinoa', false, 2), ('C', 'Amaranthus retroflexus', false, 3), ('D', 'Chenopodium quinoa', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The centre of origin of potato is', null, 'Potato (Solanum tuberosum) originated in the Andes of South America (Peru-Bolivia region).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Europe', false, 1), ('B', 'Asia', false, 2), ('C', 'South America', true, 3), ('D', 'North America', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Huanglongbing (HLB) is caused by', null, 'HLB (citrus greening) is caused by phloem-limited bacteria, ''Candidatus Liberibacter'' species, spread by citrus psyllids.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bacteria', true, 1), ('B', 'Fungus', false, 2), ('C', 'Nematodes', false, 3), ('D', 'Virus', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When did Bhutan join World Trade Organization?', null, 'Bhutan applied in 1999 but has not yet joined the WTO; accession talks resumed in 2026.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Did not join yet', true, 1), ('B', '1999', false, 2), ('C', '2015', false, 3), ('D', '2008', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Some of the medicinal plants are collected from high altitude areas for making traditional medicines and they are', null, 'Aconitum, Gentiana urnula and Meconopsis horridula are high-altitude (alpine) medicinal plants; the other sets are low/ mid-altitude species.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cinnamomum bejolghota, Amomum subulatum & Zingiber officinale', false, 1), ('B', 'Terminalia bellirica, Punica granatum & Phyllanthus emblica', false, 2), ('C', 'Aconitum orochryseum, Gentiana urnula & Meconopsis horridula', true, 3), ('D', 'Aquilaria malaccensis, Piper mullesus & Terminalia chebula', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Long day plants flower when the length of photoperiod is more than 14 hours. The example of long day plants are', null, 'Radish and carrot are long-day plants (they bolt and flower in long days); sweet potato and chayote are short-day; tomato and pepper are day-neutral.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sweet potato and chayote', false, 1), ('B', 'Radish and carrot', true, 2), ('C', 'Beans and potato', false, 3), ('D', 'Tomato and pepper', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The availability of plant nutrients in the soil is affected by the soil reaction (soil pH). When the soil pH goes below 6.5, the following nutrients become unavailable:', null, 'In acid soils (pH below about 6-6.5) phosphorus, calcium, magnesium and molybdenum become less available, while iron, manganese, zinc and boron become more available.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Potassium, sulphur, copper and chlorine', false, 1), ('B', 'Phosphorus, magnesium, molybdenum and calcium', true, 2), ('C', 'Carbon, hydrogen, oxygen and nitrogen', false, 3), ('D', 'Iron, manganese, boron and zinc', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Nuclear polyhedrosis virus (NPV), a bio-control agent, was found effective in controlling', null, 'NPV of Helicoverpa armigera (HaNPV) is a widely used bio-pesticide against the gram pod borer/ tomato fruit borer; it does not control leafhoppers or nematodes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Meloidogyne species', false, 1), ('B', 'All of the above', false, 2), ('C', 'Empoasca species', false, 3), ('D', 'Helicoverpa armigera', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which are the major constituents of organic compounds like carbohydrates and fats found in the plants and provide energy required for growth and development?', null, 'Carbon, hydrogen and oxygen (from CO2 and water) make up carbohydrates and fats - over 90% of plant dry matter.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Carbon, hydrogen & oxygen', true, 1), ('B', 'Calcium, magnesium and sulphur', false, 2), ('C', 'Iron, manganese and copper', false, 3), ('D', 'Nitrogen, phosphorus and potassium', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The use of nitrification inhibitors is to', null, 'Nitrification inhibitors slow the conversion of ammonium to nitrate, reducing leaching and denitrification losses, so nitrogen-use efficiency rises.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'no effect.', false, 1), ('B', 'stop the release of nutrient from soil.', false, 2), ('C', 'decrease the nitrogen-use efficiency.', false, 3), ('D', 'increase the nitrogen-use efficiency.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Soils having low pH, low cation exchange capacity, low status of base especially Ca, Mg and K along with toxicity of Al and Mn. What soil type is this?', null, 'Low pH, low CEC, low Ca, Mg and K and Al/ Mn toxicity are the features of acid soils.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Saline soils', false, 1), ('B', 'Alkali soils', false, 2), ('C', 'Acid soils', true, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '_________________ are considered to be the most efficient and effective pollinators of apple trees.', null, 'Honeybees are the main and most effective pollinators of apple, which needs cross-pollination.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Butterflies & moths', false, 1), ('B', 'Beetles', false, 2), ('C', 'Honeybees', true, 3), ('D', 'Birds', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Presence of a chemical inhibitor is responsible for dormancy in seeds of most temperate fruits such as apple, pear, peach, etc. What chemical inhibitor is it?', null, 'Abscisic acid in the seed coat/ embryo keeps temperate fruit seeds dormant; it is broken down by stratification (moist chilling).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ethrel', false, 1), ('B', 'Abscisic acid', true, 2), ('C', 'Gibberellic acid', false, 3), ('D', 'Benzyl adenine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Pumice is a kind of growing media having', null, 'Pumice is a light, porous volcanic rock used as a growing medium for drainage and aeration.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Aquatic origin', false, 1), ('B', 'Volcanic origin', true, 2), ('C', 'Organic origin', false, 3), ('D', 'Swamp origin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The scientific name for shiitake mushroom is', null, 'Shiitake is Lentinula edodes; Agaricus bisporus is button mushroom, Pleurotus ostreatus oyster mushroom, Volvariella volvacea paddy-straw mushroom.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lentinula edodes', true, 1), ('B', 'Volvariella volvacea', false, 2), ('C', 'Pleurotus ostreatus', false, 3), ('D', 'Agaricus bisporus', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Ripening transforms a physically mature but inedible plant organ into a visually attractive taste and smell sensation. Ripening can be achieved by', null, 'Ethylene triggers and speeds ripening of climacteric fruits; high CO2, low temperature and waxing delay it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'increasing CO2 concentration.', false, 1), ('B', 'skin coating with wax.', false, 2), ('C', 'storing at low temperature.', false, 3), ('D', 'application of ethylene.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'One of the most common permitted food preservative is', null, 'Sodium benzoate is a widely permitted preservative (effective in acidic foods); boric acid is not permitted in food.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Magnesium sulphate', false, 1), ('B', 'Calcium chloride', false, 2), ('C', 'Boric acid', false, 3), ('D', 'Sodium benzoate', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most easiest method of propagating tulips, daffodils and narcissus is through', null, 'Tulips, daffodils and narcissus are bulbous plants propagated most easily by offset bulbs (bulblets).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cuttings', false, 1), ('B', 'Bulbs', true, 2), ('C', 'Seeds', false, 3), ('D', 'Rhizomes', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The purpose of the “pad and fan” system commonly used in the greenhouses is to', null, 'In a pad-and-fan system air is drawn through wet pads; evaporation cools the air (it raises, not lowers, humidity).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'reduce air temperature.', true, 1), ('B', 'increase air temperature.', false, 2), ('C', 'supply more carbon dioxide.', false, 3), ('D', 'reduce relative humidity.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'One vitamin deficiency is a major public health concern in lower income countries and is the leading cause of preventable childhood blindness & night blindness. Which one is it?', null, 'Vitamin A deficiency is the leading cause of preventable childhood blindness and causes night blindness.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vitamin E deficiency', false, 1), ('B', 'Vitamin C deficiency', false, 2), ('C', 'Vitamin A deficiency', true, 3), ('D', 'Vitamin B deficiency', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A trap crop is a plant that attracts agricultural creatures usually insects, away from nearby crops. An example of a trap crop is', null, 'Marigold is a classic trap crop, e.g. attracting Helicoverpa away from tomato and repelling/ trapping nematodes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Marigold', true, 1), ('B', 'Rose', false, 2), ('C', 'Soybeans', false, 3), ('D', 'Cotton', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on photoperiodism.

a) What do you understand by day-neutral, long-day and short-day plants? (2 marks)', 'a) Plants respond to the length of day and night (photoperiodism). Long-day plants flower only when the day is longer than a critical length (the night shorter), as in late spring and summer - e.g. radish, carrot, spinach, lettuce, beetroot. Short-day plants flower only when the day is shorter than a critical length (the night longer), as in autumn - e.g. chrysanthemum, poinsettia, sweet potato, many rice varieties. Day-neutral plants flower regardless of day length, once they reach a certain age or size.', null, '[{"point": "Long-day plants flower when days are longer than a critical length (short nights), e.g. radish, carrot, spinach, lettuce; short-day plants flower when days are shorter than a critical length (long nights), e.g. chrysanthemum, poinsettia, sweet potato", "marks": 1.2}, {"point": "Day-neutral plants flower regardless of day length, once they reach a certain age/ size", "marks": 0.8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-horti2016-s1', 1, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on photoperiodism.

b) What are the advantages of growing day-neutral plants? (2 marks)', 'b) Advantages of day-neutral plants: they can be grown in any season and at different latitudes and altitudes; they allow year-round, off-season and staggered production and continuous harvesting (e.g. day-neutral strawberries fruit through the season); flowering is not delayed or prevented by an unsuitable day length; one variety suits many areas; and farmers can time harvests for better prices.', null, '[{"point": "Can be grown in any season/ latitude/ altitude, year-round and off-season production, staggered planting, continuous harvest, fewer flowering failures, wide adaptability, higher income", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-horti2016-s1', 2, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on photoperiodism.

c) Name some day-neutral plants. (1 mark)', 'c) Examples: tomato, chilli/ sweet pepper, cucumber, day-neutral strawberry, maize, French bean, rose and sunflower.', null, '[{"point": "Any of: tomato, chilli/ pepper, cucumber, day-neutral strawberry, maize, beans, rose, sunflower", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-horti2016-s1', 3, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'There are several systems of classifying the diverse vegetable crops grown throughout the world. What are they?', 'Vegetables can be classified in several ways: 1. Botanical classification - by family, genus and species, which groups crops with similar flowers, pests and needs: Solanaceae (tomato, potato, brinjal, chilli), Cucurbitaceae (cucumber, pumpkin, squash), Brassicaceae (cabbage, cauliflower, radish), Fabaceae (beans, peas), Alliaceae/ Amaryllidaceae (onion, garlic). 2. By the edible part used - root (carrot, radish), tuber (potato), bulb (onion, garlic), stem (asparagus, kohlrabi), leaf (spinach, cabbage, lettuce), flower/ inflorescence (cauliflower, broccoli), immature or mature fruit (tomato, okra, cucumber) and seed (pea, beans). 3. By temperature requirement/ season - cool-season crops (cabbage, peas, carrot, spinach) and warm-season crops (tomato, chilli, beans, cucurbits); or hardy, semi-hardy and tender to frost. 4. By life cycle - annual (tomato, okra), biennial (cabbage, carrot, onion grown for seed) and perennial (asparagus, chayote). 5. By method of cultivation and use (horticultural classification) - cole crops, root crops, bulb crops, solanaceous fruit vegetables, cucurbits, legumes, salad crops, greens/ potherbs and perennial vegetables. Other bases are tolerance to soil acidity or salinity and rooting depth.', null, '[{"point": "Botanical classification: by family, genus, species (e.g. Solanaceae - tomato, potato, brinjal; Cucurbitaceae; Brassicaceae)", "marks": 1}, {"point": "Classification by edible part used: roots, tubers, bulbs, stems, leaves, flowers (inflorescence), fruits, seeds (e.g. carrot, potato, onion, asparagus, spinach, cauliflower, tomato, pea)", "marks": 1}, {"point": "Classification by temperature/ season: cool-season (cabbage, pea) and warm-season (tomato, cucurbits); hardy, semi-hardy, tender", "marks": 1}, {"point": "Classification by life cycle: annual, biennial, perennial", "marks": 1}, {"point": "Classification by method of culture/ use: e.g. cole crops, root crops, bulb crops, solanaceous, cucurbits, salad crops, greens/ potherbs, legumes; also by tolerance to soil acidity, salinity or rooting depth", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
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
  values ('ME', 'short_answer', 'The overall ''quality'' of a seed lot is composed of several different aspects, each of which can be separately defined and determined. What are they?', 'The quality of a seed lot is made up of: 1. Genetic purity - the seed is true to the named variety (trueness to type), without off-types or admixture with other varieties. 2. Physical (analytical) purity - the percentage by weight of pure seed of the crop, free from inert matter (soil, chaff, stones), weed seeds and seeds of other crops. 3. Germination - the percentage of seeds that produce normal seedlings under standard laboratory conditions. 4. Vigour - the ability of the seeds to emerge quickly and uniformly and to establish strong seedlings under field conditions, including stress. 5. Moisture content - low enough for safe storage (often 8-12% depending on the crop), as high moisture lowers viability and encourages fungi and insects. 6. Seed health - freedom from seed-borne pathogens (fungi, bacteria, viruses) and insect infestation. 7. Physical attributes - seed size, weight (test weight), uniformity and colour, and freedom from mechanical damage. Each is measured separately by standard seed tests (e.g. ISTA rules), and certified seed must meet minimum standards for each.', null, '[{"point": "Genetic purity (true to variety/ trueness to type) and physical purity (free from inert matter, weed seeds, other crop seeds)", "marks": 1.5}, {"point": "Germination capacity and seed vigour", "marks": 1.5}, {"point": "Moisture content (safe storage)", "marks": 0.5}, {"point": "Seed health (free from seed-borne diseases and insects)", "marks": 1}, {"point": "Physical attributes: size, weight/ uniformity, colour, test weight; freedom from damage", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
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
  values ('ME', 'passage', 'Case 1
The primary mandate of Department of Agriculture is to enhance crop production towards improving food and nutrition security, reducing poverty and increasing household income. However, crop production is far less than what is required. For example, vegetable self-sufficiency stands at 86% and rice self-sufficiency stands at 45%. We need to enhance production further in order to make Bhutan self-sufficient in food production and also to improve the household income and nutritional status of Bhutanese people. Your write-up should cover the following key questions.

1. What are the key interventions that need to be implemented to make Bhutan self-sufficient in food production? (20 marks)', 'Bhutan''s low self-sufficiency (in 2016 about 86% for vegetables and 45% for rice) comes from small, steep and scattered farms, land left fallow, shortage of farm labour as youth migrate, limited irrigation, crop losses to wild animals, pests and climate, and weak marketing. Key interventions:
Land and water: protect agricultural land from conversion, bring fallow land back into use, develop terraces and land, and expand irrigation - new and renovated canals, water harvesting ponds, and efficient drip and sprinkler systems so that a second crop or winter vegetables can be grown.
Inputs and technology: supply quality seeds and planting materials of high-yielding, hybrid and climate-resilient varieties on time; improve soil fertility with compost, farmyard manure, green manure and balanced fertilisers; promote protected cultivation (polyhouses, low tunnels) for off-season and winter vegetables; use integrated pest and disease management to cut losses.
Mechanisation and wildlife: farm machinery suited to terraces (power tillers, mini-tillers, transplanters, threshers) to overcome labour shortage, with hiring services; solar/ electric fencing, guarding and crop insurance against human-wildlife conflict, a major cause of fallow land.
Extension, research and people: cluster and commercial farming, group/ cooperative farming, incentives for youth to farm, strong extension and farmer training, and research on improved varieties and practices, climate-smart agriculture and adaptation.
Markets and support: farm roads, collection centres, cold storage and post-harvest handling to cut losses; assured markets (buy-back schemes, school and institutional feeding using local produce, support prices), access to credit, and policies favouring import substitution; regular monitoring of production and self-sufficiency targets. Together these raise yields, area and income, making Bhutan more self-sufficient and its people better nourished.', null, '[{"point": "Land and water: protect and bring back fallow/ uncultivated land, land development and terracing, irrigation (new schemes, renovation, drip/ sprinkler, water harvesting)", "marks": 4}, {"point": "Inputs and technology: quality seeds and planting materials of improved/ hybrid varieties, soil fertility (organic manure, balanced fertilisers), protected cultivation (greenhouses) for off-season vegetables, integrated pest management", "marks": 4}, {"point": "Farm mechanisation (power tillers, transplanters, harvesters) to overcome labour shortage; human-wildlife conflict control (electric fencing, insurance)", "marks": 4}, {"point": "Extension, research and capacity: commercial/ cluster farming, youth in agriculture, training, research on varieties and practices, climate-resilient agriculture", "marks": 4}, {"point": "Markets and support: farm roads, collection and storage (cold stores), post-harvest management, buy-back/ minimum support prices, credit, cooperatives, import substitution policies; monitoring of self-sufficiency", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-horti2016-case1', 1, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
The primary mandate of Department of Agriculture is to enhance crop production towards improving food and nutrition security, reducing poverty and increasing household income. However, crop production is far less than what is required. For example, vegetable self-sufficiency stands at 86% and rice self-sufficiency stands at 45%. We need to enhance production further in order to make Bhutan self-sufficient in food production and also to improve the household income and nutritional status of Bhutanese people. Your write-up should cover the following key questions.

2. What do you understand by the term ''plant breeding''? How can plant breeding play a role in increasing Bhutan''s food self-sufficiency target? (15 marks)', 'Plant breeding is the art and science of improving the genetic make-up of crop plants to produce new varieties that are better than the existing ones in yield, quality, resistance to pests and diseases, and adaptation to the environment.
Main methods: plant introduction and adaptation trials; selection (mass and pure-line selection) from local landraces; hybridisation followed by selection (pedigree, bulk, backcross); F1 hybrid varieties that exploit heterosis; mutation breeding; polyploidy; and modern tools such as marker-assisted selection and tissue culture.
Role in food self-sufficiency: (1) High-yielding varieties and hybrids of rice, maize, potato and vegetables raise output from the same small area of land, which is critical in Bhutan where arable land is limited. (2) Resistance and tolerance - varieties resistant to rice blast, potato late blight, maize diseases and insect pests, and tolerant of cold at high altitude, drought, flooding and other effects of climate change, reduce crop losses. (3) Adaptation to Bhutan''s very different altitudes and seasons - early, late and off-season varieties, cold-tolerant rice for higher valleys, varieties suited to winter cropping in the south - extend the growing season and cropping intensity. (4) Quality and nutrition - biofortified varieties (e.g. zinc or iron-rich rice, vitamin A-rich crops), better taste and keeping quality improve nutrition and reduce post-harvest losses. (5) Using and conserving local landraces (e.g. red rice) as breeding material and producing seed of released varieties within the country make the seed system self-reliant. Bhutan''s agricultural research centres have released many improved rice, maize and vegetable varieties through introduction, selection and hybridisation; continued breeding and seed multiplication are a long-term base for self-sufficiency.', null, '[{"point": "Definition: the art and science of changing the genetic make-up of plants to develop improved varieties (yield, quality, resistance, adaptation)", "marks": 3}, {"point": "Methods: introduction and selection (mass, pure-line), hybridisation and selection, hybrid varieties (heterosis), mutation breeding, polyploidy, molecular marker-assisted selection/ biotechnology", "marks": 4}, {"point": "Role: high-yielding varieties and hybrids for rice, maize and vegetables; resistance to diseases and pests (blast, late blight, HLB-tolerant rootstocks); tolerance of cold, drought, flood and climate change", "marks": 5}, {"point": "Role: varieties for different altitudes/ seasons (off-season, early/ late), better nutrition (biofortified), quality and shelf life; local seed production and conserving local landraces; Bhutan examples (released rice/ maize/ vegetable varieties)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-horti2016-case1', 2, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
The primary mandate of Department of Agriculture is to enhance crop production towards improving food and nutrition security, reducing poverty and increasing household income. However, crop production is far less than what is required. For example, vegetable self-sufficiency stands at 86% and rice self-sufficiency stands at 45%. We need to enhance production further in order to make Bhutan self-sufficient in food production and also to improve the household income and nutritional status of Bhutanese people. Your write-up should cover the following key questions.

3. What is food fortification? Should Bhutan go for food fortification in order to improve our food and nutrition security? If so, which food or crop should we fortify? (15 marks)', 'Food fortification is the deliberate addition of essential micronutrients - vitamins and minerals such as iron, folic acid, vitamin B12, zinc, iodine and vitamins A and D - to foods that people commonly eat, in order to improve the nutritional quality of the diet and public health with little change in eating habits. It can be mass (staples for everyone), targeted (e.g. foods for young children or school meals) or market-driven; biofortification raises nutrient levels in the crop itself through breeding or fertilisers.
Should Bhutan fortify? Yes - as a cost-effective complement to (not a replacement for) a diverse diet, nutrition education and supplementation. Micronutrient deficiencies such as anaemia (iron deficiency) in women and children, and deficiencies of vitamin A, zinc and B-vitamins, have been public health concerns, while diets are dominated by rice and many people cannot afford a varied diet throughout the year. Fortification reaches large numbers of people through foods already eaten, needs no change in behaviour and has a high return. It needs food standards and legislation, quality control at mills and importers, monitoring and attention to cost, so that it is safe and effective.
What to fortify: rice, the main staple (fortified rice kernels with iron, folic acid, vitamin B12 and zinc, starting with school feeding and institutions); wheat flour and noodles; edible oil with vitamins A and D; salt with iodine (Bhutan already uses iodised salt, which controlled iodine deficiency); and, through agriculture, biofortified crops such as orange-fleshed sweet potato and vitamin A maize, zinc- and iron-rich rice and iron-rich beans. Staples that are centrally processed or imported are the most practical to fortify.', null, '[{"point": "Definition: deliberately adding essential micronutrients (vitamins, minerals) to commonly eaten foods to improve nutritional quality and public health; types - mass, targeted, market-driven; biofortification through breeding/ agronomy", "marks": 4}, {"point": "Should Bhutan: yes, as a cost-effective complement to dietary diversity and supplementation, because micronutrient deficiencies (anaemia/ iron, vitamin A, iodine, zinc, folate) persist, especially in women and children; reasoned argument with conditions (standards, monitoring, costs)", "marks": 5}, {"point": "Which foods: staples eaten widely - rice (fortified rice kernels with iron, folic acid, B12), wheat flour, edible oil (vitamins A and D), salt (iodine - already iodised in Bhutan), and biofortified crops (orange-fleshed sweet potato, zinc rice, iron beans), with justification", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-horti2016-case1', 3, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Propagation is an art of multiplication of plants. The fruit plants are propagated both by sexual or asexual methods. In sexual method, the plants are raised from seeds whereas in asexual method, the plants are raised from a vegetative part. Both the methods have their own advantages and disadvantages. Please write an essay on propagation covering the following topics.

1. Advantages and disadvantages of sexual and asexual methods of propagation. (10 marks)', 'Sexual propagation (from seed). Advantages: simple and cheap; large numbers of plants can be raised; seedling trees are vigorous, long-lived and deep-rooted, tolerant of drought; it is the only practical method for some crops (papaya, many vegetables, arecanut, coconut) and for raising rootstocks; it creates variation used by breeders to develop new varieties; most viruses are not carried through seed; in polyembryonic mango and citrus, nucellar seedlings come true to type. Disadvantages: seedlings of cross-pollinated fruit trees are not true to type and vary in yield and quality; they have a long juvenile period and bear late; trees are tall and hard to spray, prune and harvest; the benefits of special rootstocks cannot be used; seedless varieties cannot be raised.
Asexual (vegetative) propagation. Advantages: plants are true to type and uniform; they bear earlier; rootstocks give dwarfing, tolerance to soil problems, pests and diseases (e.g. collar rot, woolly aphid); seedless varieties (banana, pineapple, grape) can be multiplied; varieties can be changed by top-working and damaged trees repaired (bridge grafting). Disadvantages: more costly and needs skilled labour; fewer plants from one mother; some vegetatively raised plants are shorter-lived or shallow-rooted; viruses and other diseases pass from mother plants; no new variation is produced.', null, '[{"point": "Sexual - advantages: easy and cheap, large numbers, long-lived and vigorous deep-rooted trees, only way for some crops (papaya, many vegetables) and for raising rootstocks, new varieties in breeding, polyembryony (true-to-type nucellar seedlings in mango/ citrus), virus-free mostly", "marks": 2.5}, {"point": "Sexual - disadvantages: not true to type (variable), long juvenile period/ late bearing, tall trees hard to manage, cannot use rootstock benefits, seedless crops cannot be raised", "marks": 2.5}, {"point": "Asexual - advantages: true to type (uniform), early bearing, dwarf/ manageable trees, use of rootstocks (disease/ soil tolerance, dwarfing), seedless varieties, top-working/ changing varieties, repairing trees", "marks": 2.5}, {"point": "Asexual - disadvantages: costly, needs skill, fewer plants, shorter-lived and shallow-rooted in some, can spread viruses/ diseases, no new variation", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-horti2016-case2', 1, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Propagation is an art of multiplication of plants. The fruit plants are propagated both by sexual or asexual methods. In sexual method, the plants are raised from seeds whereas in asexual method, the plants are raised from a vegetative part. Both the methods have their own advantages and disadvantages. Please write an essay on propagation covering the following topics.

2. Describe the different vegetative methods of propagation. (20 marks)', '1. Cuttings: a detached piece of stem, root or leaf is made to form roots and shoots. Stem cuttings may be hardwood (dormant mature wood - grape, fig, pomegranate, apple rootstocks), semi-hardwood (lemon, olive), softwood (rose, hibiscus) or herbaceous (chrysanthemum, carnation); root cuttings (blackberry, breadfruit) and leaf cuttings (begonia) are also used. Rooting hormones such as IBA, mist and suitable media improve rooting.
2. Layering: roots are formed on a stem while it is still attached to the mother plant, then it is detached. Types: simple layering (bending a shoot into the soil), tongue, tip layering (blackberry), serpentine, trench, mound or stool layering (apple rootstocks such as M9, MM106; guava), and air layering or gootee (litchi, guava, pomegranate), where a ringed shoot is wrapped in moist moss and polythene.
3. Grafting: a scion (shoot of the desired variety) is joined to a rootstock so that their cambium layers unite and grow as one plant. Methods: whip and tongue (apple, pear), cleft (top-working, walnut, mango), veneer and side grafting (mango, cashew), approach grafting or inarching (mango, sapota), softwood and epicotyl/ stone grafting (mango), and bridge grafting to repair damaged trunks.
4. Budding: a single bud with a piece of bark is inserted into the rootstock - a form of grafting that saves scion wood. Types: T or shield budding (citrus, rose, peach, apple), patch budding (thick-barked plants such as walnut, mango), chip budding (apple, grape), ring and I-budding.
5. Specialised vegetative structures: runners and stolons (strawberry), suckers (banana, pineapple), slips and crowns (pineapple), offsets (date palm), bulbs (onion, tulip), corms (gladiolus), stem tubers (potato), rhizomes (ginger, turmeric, cardamom) and tuberous roots (sweet potato, dahlia).
6. Micropropagation: aseptic culture of small plant parts on nutrient media to produce large numbers of identical, disease-free plants (banana, strawberry, potato).', null, '[{"point": "Cuttings: stem (hardwood, semi-hardwood, softwood, herbaceous), root and leaf cuttings, use of rooting hormones (IBA), examples (grape, fig, pomegranate, rose)", "marks": 4}, {"point": "Layering: simple/ tongue, trench, mound (stool), air layering (gootee), serpentine, tip layering, examples (litchi, guava, apple rootstocks)", "marks": 4}, {"point": "Grafting: whip/ tongue, cleft, veneer, side, approach (inarching), soft-wood/ epicotyl, bridge grafting, examples (apple, mango, walnut)", "marks": 4}, {"point": "Budding: T or shield budding, patch, chip, ring, I-budding, examples (citrus, peach, apple, rose)", "marks": 4}, {"point": "Specialised structures: runners/ stolons, suckers, offsets, crowns/ slips, bulbs, corms, tubers, rhizomes, tuberous roots; and micropropagation (tissue culture)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-horti2016-case2', 2, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Propagation is an art of multiplication of plants. The fruit plants are propagated both by sexual or asexual methods. In sexual method, the plants are raised from seeds whereas in asexual method, the plants are raised from a vegetative part. Both the methods have their own advantages and disadvantages. Please write an essay on propagation covering the following topics.

3. What is the most common method of propagating the following fruits and nuts: (i) apple; (ii) mandarin; (iii) arecanut? (10 marks)', '(i) Apple: by grafting and budding. The scion variety (e.g. Red/ Royal/ Golden Delicious) is tongue (whip and tongue) grafted in late winter or T/ chip budded in summer onto rootstocks - seedling (crab apple) rootstocks or clonal Malling and Malling-Merton rootstocks (M9, M26, MM106, MM111) which are themselves multiplied by mound (stool) layering.
(ii) Mandarin: traditionally by seed - mandarin is polyembryonic, so nucellar seedlings are largely true to type, and seedling orchards are common in Bhutan; for improved orchards, by T (shield) budding of selected scions onto rootstocks such as rough lemon, Rangpur lime, trifoliate orange or Troyer/ Carrizo citrange, using certified disease-free (HLB- and CTV-free) budwood raised in insect-proof nurseries.
(iii) Arecanut: only by seed. Fully ripe nuts from high-yielding, regular-bearing mother palms are sown in a nursery; seedlings are raised in beds or polybags for 12-18 months and the vigorous ones transplanted. Arecanut, a single-stemmed palm, cannot be propagated vegetatively.', null, '[{"point": "(i) Apple: grafting (whip and tongue/ tongue grafting in winter) or T/ chip budding of the scion variety on seedling (crab apple) or clonal rootstocks (M9, M26, MM106, MM111) raised by mound/ stool layering", "marks": 4}, {"point": "(ii) Mandarin: seedlings (polyembryonic, nucellar - common in Bhutan) and T-budding/ shield budding on rootstocks such as rough lemon, Rangpur lime, trifoliate orange/ Troyer citrange; disease-free certified budwood", "marks": 3}, {"point": "(iii) Arecanut: only by seed (sexual) - selected mother palms, ripe nuts sown in nursery, seedlings transplanted; no vegetative method", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-horti2016-case2', 3, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
Propagation is an art of multiplication of plants. The fruit plants are propagated both by sexual or asexual methods. In sexual method, the plants are raised from seeds whereas in asexual method, the plants are raised from a vegetative part. Both the methods have their own advantages and disadvantages. Please write an essay on propagation covering the following topics.

4. Micropropagation and its advantages and disadvantages. (10 marks)', 'Micropropagation is the rapid multiplication of plants in vitro: small pieces of tissue (explants such as shoot tips, meristems or nodal segments) are surface-sterilised and grown under aseptic conditions on a nutrient medium (e.g. MS medium) with sugar and growth regulators (cytokinins for shoot multiplication, auxins for rooting) under controlled light and temperature. Stages: (1) selection and preparation of the mother plant; (2) establishment of a clean culture; (3) shoot multiplication by repeated subculture; (4) rooting; (5) hardening (acclimatisation) in a greenhouse before field planting. It is used for banana, strawberry, potato, orchids, apple rootstocks and many ornamentals.
Advantages: very rapid multiplication of large numbers of plants from a small amount of material; plants are true to type and uniform; disease- and virus-free plants through meristem culture; production all year round in a small space independent of season; useful for crops that are hard to propagate by conventional methods or seedless; safe exchange and conservation of germplasm.
Disadvantages: high cost of laboratory, equipment, chemicals and skilled staff; risk of contamination that can wipe out cultures; somaclonal variation (off-types) after many subcultures; losses during hardening; a hidden pathogen or a wrong clone can be multiplied on a large scale; not economic for crops easily propagated by cheaper methods.', null, '[{"point": "Definition and stages: in-vitro aseptic culture of small explants (shoot tip, meristem, node) on nutrient medium with growth regulators; stages - establishment, multiplication, rooting, hardening/ acclimatisation", "marks": 4}, {"point": "Advantages: rapid mass multiplication, true to type, disease-/ virus-free (meristem culture), year-round in small space, uniform plants, conservation and exchange of germplasm, difficult-to-propagate crops", "marks": 3}, {"point": "Disadvantages: costly lab, equipment and skilled staff; contamination; somaclonal variation; hardening losses; risk of mass multiplying a hidden pathogen or error; not economic for all crops", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Horticulture", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-horti2016-case2', 4, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Citrus tristeza virus (CTV) is spread from tree to tree in the field mainly by', null, 'CTV is transmitted by aphids (Toxoptera citricida is the most efficient vector) and by infected budwood; psyllids spread HLB, not CTV.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'wind-blown spores', false, 1), ('B', 'soil nematodes', false, 2), ('C', 'citrus psyllids', false, 3), ('D', 'aphids, especially the brown citrus aphid', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Codex Alimentarius international food standards are set by a commission run jointly by', null, 'The Codex Alimentarius Commission was set up by FAO and WHO in 1963; its standards are the reference for food safety in international trade.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'IFAD and UNDP', false, 1), ('B', 'WTO and UNEP', false, 2), ('C', 'FAO and WHO', true, 3), ('D', 'UNICEF and WFP', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a MICRONUTRIENT for plants?', null, 'Boron is needed in very small amounts (micronutrient); N and K are primary and Ca a secondary macronutrient.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Calcium', false, 1), ('B', 'Potassium', false, 2), ('C', 'Boron', true, 3), ('D', 'Nitrogen', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following apple varieties has a LOW chilling requirement and can be grown in warmer, lower-elevation areas?', null, 'Anna needs only about 200-300 chilling hours, while the Delicious group needs roughly 800-1000 or more.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Anna', true, 1), ('B', 'Golden Delicious', false, 2), ('C', 'Royal Delicious', false, 3), ('D', 'Red Delicious', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
commit;

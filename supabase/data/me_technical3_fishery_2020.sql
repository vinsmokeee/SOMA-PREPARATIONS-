-- ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'fishery-science', 'Fishery Science' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'fishery') is null then raise exception 'unknown specialisation fishery'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which organism produces most of the food in an aquatic ecosystem?', null, 'Phytoplankton are the main primary producers of most aquatic ecosystems.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Fishery Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fish', false, 1), ('B', 'Moina', false, 2), ('C', 'Zooplankton', false, 3), ('D', 'Phytoplankton', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For induced breeding in carps, which of the following is NOT used?', null, 'Methyltestosterone is an androgen used for sex reversal (all-male tilapia), not for inducing spawning; Ovaprim, Ovatide and Wova-FH are GnRH-analogue spawning agents.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Fishery Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ovaprim', false, 1), ('B', 'Ovatide', false, 2), ('C', 'Wova-FH', false, 3), ('D', 'Methyltestosterone', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What distinguishes nekton from benthos?', null, 'Nekton swim actively in the water column; benthos live on or in the bottom, often attached or sedentary.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Fishery Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'One is a predator and the other is a primary producer.', false, 1), ('B', 'One swims freely and the other is often attached to hard surfaces.', true, 2), ('C', 'One lives only in rivers and the other lives only in lakes.', false, 3), ('D', 'One lives in freshwater and the other lives in salt water.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Whirling disease in trout is caused by', null, 'Whirling disease is caused by the myxozoan parasite Myxobolus cerebralis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Fishery Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fungi', false, 1), ('B', 'Parasites', true, 2), ('C', 'Bacteria', false, 3), ('D', 'Virus', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The introduction of new species and the escape of exotic species from aquaculture into indigenous water will be of concern because these species', null, 'Exotic species can change habitats, disrupt native communities and bring in parasites and diseases.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Fishery Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above.', true, 1), ('B', 'can disrupt the indigenous plant and animal communities.', false, 2), ('C', 'have the potential to alter the new host environment.', false, 3), ('D', 'can introduce parasites and diseases.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Harachu community fishery in Wangdiphodrang is known for', null, 'The Harachhu community fishery (Wangdue Phodrang) is known for Nye-Dotshem (Nya Dosem), a traditional smoked snow trout product.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Fishery Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Carp production', false, 1), ('B', 'Nye-Dotshem production', true, 2), ('C', 'Fish fillet production', false, 3), ('D', 'Trout production', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which fish is important for caviar?', null, 'Caviar is the salted roe of sturgeon.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Fishery Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mackerel', false, 1), ('B', 'Snow trout', false, 2), ('C', 'Carps', false, 3), ('D', 'Sturgeon', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The omega 3 fatty acid is', null, 'Alpha-linolenic acid (18:3 n-3) is an omega-3 fatty acid; palmitic and stearic are saturated, oleic is omega-9.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Fishery Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Oleic acid', false, 1), ('B', 'Linolenic acid', true, 2), ('C', 'Stearic acid', false, 3), ('D', 'Palmitic acid', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A wetland that contains a mixture of fresh water and salt water is called', null, 'An estuary is where river water mixes with sea water (brackish water).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Fishery Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Estuary', true, 1), ('B', 'Stream', false, 2), ('C', 'River', false, 3), ('D', 'Pond', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the scientific name of rainbow trout?', null, 'Rainbow trout is Oncorhynchus mykiss; Salmo trutta is brown trout, Salvelinus fontinalis brook trout.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Fishery Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Schizothroaxrichardsonii', false, 1), ('B', 'Salvelinus fontinalis', false, 2), ('C', 'Oncorhyncus mykiss', true, 3), ('D', 'Salmo trutta', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT the basic method used in taxonomic studies?', null, 'Colour patterns (morphology), karyotypes and electrophoresis are taxonomic methods; feeding behaviour is not a basic one.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Fishery Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Electrophoresis', false, 1), ('B', 'Karyotypes', false, 2), ('C', 'Feeding behaviour', true, 3), ('D', 'Colour patterns', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The major cause of spoilage of fish is by the action of', null, 'Bacterial action (with autolytic enzymes) is the main cause of fish spoilage.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Fishery Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bacteria', true, 1), ('B', 'Virus', false, 2), ('C', 'Protozoa', false, 3), ('D', 'Fungus', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following fishes is viviparous?', null, 'Many sharks give birth to live young (viviparous); salmon, lampreys and chimaeras lay eggs.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Fishery Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lamprey', false, 1), ('B', 'Sharks', true, 2), ('C', 'Chimeras', false, 3), ('D', 'Salmons', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The types of organisms found in a pond or lake depend on', null, 'Light, nutrients and temperature together decide which organisms live in a pond or lake.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Fishery Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above.', true, 1), ('B', 'the amount of sunlight available.', false, 2), ('C', 'the presence of nutrients.', false, 3), ('D', 'the temperature of the water.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Trammel net is a', null, 'A trammel net has three walls of netting (a fine inner net between two large-mesh outer nets).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Fishery Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bottom set gill net', false, 1), ('B', 'Single layer gill net', false, 2), ('C', 'Multiple layer gill net', true, 3), ('D', 'Drift gill net', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write short notes on the following:

a) Oviparous and viviparous. (2.5 marks)', 'a) Oviparous fish lay eggs that are fertilised and develop outside the mother''s body; the embryo feeds on yolk. Most bony fishes, such as carps and trout, are oviparous. Viviparous fish retain the eggs inside the body, where the embryos develop and receive nourishment from the mother, and give birth to live young - e.g. many sharks; guppies and Gambusia are live-bearers (often called ovoviviparous because the yolk supplies most nourishment).', null, '[{"point": "Oviparous: lay eggs, development outside the body (most bony fish, e.g. carps, trout)", "marks": 1.25}, {"point": "Viviparous: young develop inside the mother and are born alive, nourished by her (e.g. some sharks, guppy/ Gambusia - live bearers)", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Fishery Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2020-s1', 1, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write short notes on the following:

b) Biological Oxygen Demand (BOD) and Chemical Oxygen Demand (COD). (2.5 marks)', 'b) Biological Oxygen Demand (BOD) is the amount of dissolved oxygen used by micro-organisms to decompose the organic matter in a water sample, usually measured over 5 days at 20 °C (BOD5) and given in mg/L; it shows the level of organic pollution. Chemical Oxygen Demand (COD) is the oxygen needed to oxidise organic and some inorganic matter chemically with a strong oxidising agent (potassium dichromate); it is faster to measure and is always higher than BOD. High BOD or COD means the water will lose oxygen, which is harmful to fish.', null, '[{"point": "BOD: oxygen used by microbes to break down organic matter in water, measured over 5 days at 20 °C (BOD5); index of organic pollution", "marks": 1.25}, {"point": "COD: oxygen needed to chemically oxidise organic (and inorganic) matter with a strong oxidant (dichromate); quick test, COD > BOD; high values harm fish", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Fishery Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2020-s1', 2, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write short notes on the following:

a) Integrated fish farming. (1.5 marks)', 'a) Integrated fish farming combines fish culture with agriculture or livestock so that the waste of one system becomes the input of the other: pig or duck or poultry droppings fertilise the pond, pond silt is used as crop manure, and rice-fish culture uses the same field. It lowers feed and fertiliser costs, recycles nutrients and gives several products and higher income.', null, '[{"point": "Fish culture combined with crops or livestock (fish-pig, fish-duck, fish-poultry, rice-fish) so wastes of one become inputs to the other; less cost, more income", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Fishery Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2020-s2', 1, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write short notes on the following:

b) Environmental impact assessment (EIA) for fisheries and aquaculture projects. (2 marks)', 'b) Environmental impact assessment for fisheries and aquaculture projects is a systematic study done before a project is approved to predict its effects on the environment and people - e.g. effluent and nutrient pollution, loss of wetlands or mangroves, water use, escape of exotic species, disease spread, effects on wild fish and local users. Steps: screening, scoping, baseline study, prediction of impacts, mitigation measures, public consultation, EIA report, decision (environmental clearance) and monitoring.', null, '[{"point": "Systematic study before a project starts to predict its environmental (and social) effects - effluents, habitat loss, escapes, disease, water use", "marks": 1}, {"point": "Steps: screening, scoping, impact prediction, mitigation measures, public consultation, EIA report, approval and monitoring (environmental clearance)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Fishery Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2020-s2', 2, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write short notes on the following:

c) Ecosystem Based Fisheries Management (EBFM). (1.5 marks)', 'c) Ecosystem Based Fisheries Management (EBFM) manages fisheries by considering the whole ecosystem - the target stocks, their prey and predators, habitats, bycatch, climate and human uses - rather than one species at a time. Its aim is to keep ecosystems healthy and productive while giving sustainable catches.', null, '[{"point": "Management that considers the whole ecosystem - target species, predators/ prey, habitats, bycatch and human uses - instead of single species; aims at healthy ecosystems and sustainable yield", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Fishery Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2020-s2', 3, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'S2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What is fish biodiversity? What are the threats to fish diversity? (5 marks)', 'Fish biodiversity is the variety of fish life in an area at all levels: genetic diversity within species (different stocks and strains), species diversity (the number and kinds of species) and ecosystem diversity (the variety of habitats such as rivers, lakes, wetlands and seas). Bhutan''s rivers hold species such as golden mahseer, chocolate mahseer, snow trout and many small loaches and catfishes. Threats: (1) habitat loss and degradation - hydropower dams and diversions, sand and boulder mining, road building and deforestation causing siltation, draining of wetlands; (2) fragmentation of rivers by dams, which blocks migration to spawning grounds (e.g. mahseer); (3) overfishing and destructive methods - poisoning, dynamiting and electro-fishing; (4) pollution from sewage, industry, agrochemicals; (5) introduced and invasive species competing with or preying on natives and bringing diseases; (6) climate change altering temperature and flow, especially harmful to cold-water species.', null, '[{"point": "Definition: variety of fish life - genetic, species and ecosystem/ habitat diversity", "marks": 1.5}, {"point": "Threats: habitat loss/ degradation (dams, sand and gravel mining, deforestation, siltation), river fragmentation blocking migration", "marks": 1.5}, {"point": "Threats: overfishing and destructive fishing (poisoning, dynamite, electro-fishing), pollution", "marks": 1}, {"point": "Threats: invasive/ exotic species, diseases, climate change", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Fishery Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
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
  values ('ME', 'short_answer', 'Explain the difference between extensive, semi-intensive, and intensive aquaculture systems, and give examples of each. (5 marks)', 'Aquaculture systems differ in stocking density, inputs and yield. Extensive culture: fish are stocked at low density and depend almost entirely on natural food; little or no fertiliser or feed and little management; low cost and low yield (a few hundred kg per hectare per year). Examples: stocking of reservoirs and lakes, traditional village ponds, rice-fish culture. Semi-intensive culture: moderate stocking; natural food is increased by fertilising the pond with manure and inorganic fertilisers, and supplementary feed (e.g. rice bran and oil cake) is given; some water management; medium yields (about 2-5 t/ha/year). Example: composite culture of Indian and Chinese carps in Bhutan''s southern ponds. Intensive culture: high stocking density; fish rely completely on formulated, nutritionally complete feed; continuous water exchange or aeration, close monitoring of water quality and health; high yields (tens of tonnes per hectare) but high cost, energy use, disease risk and effluent. Examples: rainbow trout in raceways, recirculating aquaculture systems, cage culture, intensive shrimp farming. Moving from extensive to intensive, inputs, yields and environmental risks all increase.', null, '[{"point": "Extensive: low stocking density, relies on natural food, little or no feed/ fertiliser, low input and low yield (e.g. traditional ponds, reservoir/ lake stocking, rice-fish)", "marks": 1.5}, {"point": "Semi-intensive: moderate density, natural food boosted by fertilisation plus supplementary feed, some water management, medium yield (e.g. composite carp culture)", "marks": 1.5}, {"point": "Intensive: high density, complete formulated feed, aeration/ water exchange, close control, high yield and cost/ risk (e.g. trout raceways, RAS, cage culture, shrimp farms)", "marks": 1.5}, {"point": "Comparison of inputs, yield per hectare and environmental risk", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Fishery Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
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

1. You are planning to farm trout.
a) Draw and label a diagram of your trout farm and describe the main components of the farm. (10 marks)', 'Diagram: a stream or spring intake with a screen -> settling (sedimentation) tank -> main supply channel or pipe -> hatchery building with incubation troughs -> nursery tanks -> a series of rectangular concrete raceways (water flowing through, inlet at one end and outlet at the other) -> outlet channel -> effluent/ settling pond -> back to the stream. Broodstock ponds, a feed store, an office and laboratory, and fencing and bird netting are also labelled.
Components: (1) Water source and intake - trout need cold (about 10-18 °C), clean, oxygen-rich water in large volume, so a gravity intake from a snow-fed stream or spring is built with screens to keep out debris and wild fish. (2) Settling tank to remove silt. (3) Supply channel or pipes with valves to each unit. (4) Hatchery - incubation troughs or vertical incubators for eyed eggs and hatching, supplied with filtered water. (5) Nursery tanks for first-feeding fry and fingerlings. (6) Raceways - long, narrow concrete or earthen tanks with fast flow-through water for grow-out to table size. (7) Broodstock ponds. (8) Outlet and effluent treatment pond to settle wastes before water returns to the river. (9) Feed store, office/ lab, staff quarters, footbaths and disinfection points, and predator protection.', null, '[{"point": "Labelled layout drawn: water source/ intake, settling tank, supply canal, hatchery, nursery tanks, raceways, outlet/ effluent pond", "marks": 3}, {"point": "Water intake and supply: gravity intake from a cold, clean stream/ spring, screens, settling tank, pipes/ channels", "marks": 2}, {"point": "Hatchery (incubation troughs/ trays) and nursery tanks for fry; grow-out raceways with flow-through water", "marks": 3}, {"point": "Support facilities: feed store, office/ lab, broodstock ponds, effluent settling pond, fencing/ bird nets, biosecurity", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Fishery Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2020-case1', 1, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I

1. You are planning to farm trout.
b) Discuss atleast five essential management considerations you would make to ensure successful and sustainable productivity in your trout farm. (10 marks)', '1. Water management: keep a reliable flow of cold, clean water (best 10-18 °C, dissolved oxygen above about 7 mg/L), check temperature, oxygen, pH and ammonia daily, clean screens and settling tanks, and plan for low winter flows or floods. 2. Seed and stocking: buy disease-free eyed eggs or fingerlings from certified hatcheries (or keep good broodstock), stock at densities suited to water flow, and grade fish regularly so that sizes stay even and cannibalism and competition are reduced. 3. Feeding: use good-quality, high-protein (about 40-45%) extruded feed; feed by fish size and water temperature, several times a day for fry; avoid overfeeding which wastes money and pollutes water; record FCR and growth. 4. Health and biosecurity: footbaths and disinfection of equipment, quarantine of new fish, daily observation, removal of dead fish, prompt diagnosis with the help of veterinary/ fisheries staff, and only approved treatments; vaccination where available. 5. Environmental management: settle and treat effluent, prevent escapes of trout into rivers, follow environmental rules. 6. Business management: keep records, plan harvests to match market demand, maintain the cold chain, train staff and control costs.', null, '[{"point": "Water quality and quantity: temperature 10-18 °C, DO > 7 mg/L, adequate flow, monitoring", "marks": 2}, {"point": "Quality seed/ eyed eggs from certified sources; proper stocking density and grading", "marks": 2}, {"point": "Feeding management: high-protein formulated feed, feeding rate by size and temperature, avoid overfeeding, FCR records", "marks": 2}, {"point": "Health and biosecurity: disinfection, quarantine, regular checks, prompt diagnosis, treatment with approved drugs", "marks": 2}, {"point": "Environmental and business management: effluent treatment, prevent escapes, records, marketing/ harvest planning, trained staff", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Fishery Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2020-case1', 2, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I

2. Community Based Fisheries Management (CBFM) is a recent initiative in Bhutan. The Harachu Community Fisheries in Wangduephodrang is one such example of CBFM.
a) Explain the principle of CBFM? (5 marks)
b) Discuss the benefits of CBFM. (5 marks) (10 marks)', 'a) CBFM is based on the idea that the people who live near and depend on a fishery are best placed to look after it. The government gives a defined community the right to use and manage a fishing area, and the community shares responsibility for its management (co-management). The community forms a group with its own rules - who may fish, where, when, how much, with what gear, closed seasons and areas - set out in a management plan agreed with the government; members take part in planning, monitoring and enforcement, while the government gives legal recognition, technical help and oversight. The aim is sustainable use and conservation. In Bhutan, the Harachhu Captured Fisheries Management Group (formed in 2010, mainly Olep people of Rukha) is the first formal example.
b) Benefits: sustainable harvest and conservation of fish stocks and habitats because the community has a stake in the future; less illegal and destructive fishing because members watch over the area; lower enforcement costs for government; secure food and income for poor rural households and preservation of cultural traditions such as Harachhu''s smoked fish (Nye-Dotshem); fewer conflicts; better local knowledge in management; and empowerment and capacity building of the community.', null, '[{"point": "a) Principle: local community shares responsibility and rights with government (co-management) to manage a fishery - user rights over a defined area, community rules", "marks": 2.5}, {"point": "a) Participation in planning, decision-making, enforcement and monitoring; management plan; sustainable use and conservation; government gives legal backing and technical support", "marks": 2.5}, {"point": "b) Ecological benefits: sustainable harvest, conservation of fish and habitats, less illegal fishing", "marks": 2}, {"point": "b) Social and economic: secure livelihood and income, food, cultural traditions (e.g. smoked fish of Harachhu), ownership and lower enforcement cost, empowerment", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Fishery Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2020-case1', 3, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I

3. Write a detailed account of freshwater aquaculture systems that prevail in Bhutan. (10 marks)', 'Aquaculture in Bhutan is mainly small-scale freshwater pond culture, promoted by the Department of Livestock to raise domestic fish production and reduce imports. 1. Warm-water carp culture: the main system, in the southern foothills and lower valleys (e.g. Sarpang, Samtse, Chhukha, Samdrup Jongkhar, Dagana, Tsirang). Farmers practise composite (poly)culture of Indian major carps (rohu, catla, mrigal) and Chinese carps (silver, grass, common carp) in earthen ponds. It is mostly semi-intensive: ponds are limed and manured, and supplementary feed such as rice bran and mustard oil cake is given. Seed comes from the national warm-water aquaculture centre at Gelephu and regional centres. 2. Cold-water trout culture: rainbow and brown trout are reared in raceways and ponds fed by cold streams in higher areas (e.g. Haa and Bumthang), at government farms and an increasing number of private farms; it needs formulated high-protein feed. 3. Integrated and small-scale systems: fish ponds combined with poultry, pigs, ducks or vegetables, backyard ponds and some rice-fish culture. 4. New species: Siberian sturgeon at the Bhutan Sturgeon Farm (Harachhu) for caviar. Constraints include expensive (often imported) feed, limited seed, small markets and lack of cold chain and cultural reservations, while opportunities include import substitution and rural incomes.', null, '[{"point": "Warm-water carp culture: composite/ polyculture of Indian and Chinese carps in earthen ponds in southern foothill dzongkhags; semi-intensive with manure and supplementary feed; seed from the national aquaculture centre", "marks": 4}, {"point": "Cold-water trout culture: rainbow and brown trout in raceways/ ponds in cold areas (e.g. Haa, Bumthang) using stream water; government and private farms", "marks": 3}, {"point": "Other systems: integrated fish farming (fish with livestock/ crops), rice-fish, backyard ponds; newer species - sturgeon; constraints (feed, seed, market, cold chain)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "flag", "issues": ["Uncertain: a fact in this answer could not be confirmed from a reliable source; the subject expert must check it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Fishery Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2020-case1', 4, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I

4. Drying and smoking of fish are two common fish processing methods being practiced in Bhutan.
a) Explain in short, the principle of these two fish processing methods. (5 marks)
b) Discuss the importance of fish processing technology. (5 marks) (10 marks)', 'a) Drying: fish spoil because bacteria and the fish''s own enzymes need water. Drying removes moisture - by sun and wind, or in solar or mechanical driers - until the water content is low (roughly 15-25%), lowering water activity so that microbes and enzymes cannot act; often combined with salting. Smoking: fish is exposed to smoke from burning wood. The heat partly dries (and in hot smoking cooks) the fish, while the smoke deposits phenols, aldehydes and acids that kill or slow bacteria and act as antioxidants, and gives colour and flavour. Cold smoking (below about 30 °C) mainly flavours and dries; hot smoking (about 70-80 °C) cooks the flesh. Harachhu''s Nye-Dotshem is a traditional smoked snow trout.
b) Importance of fish processing technology: fish is highly perishable, so processing prevents spoilage and reduces post-harvest losses; it extends shelf life and allows fish to be stored for lean seasons and transported to distant markets; it adds value and creates jobs and income; it supplies protein for food and nutrition security in remote areas; it diversifies products (fillets, dried, smoked, canned, frozen) to meet consumer demand; it makes use of by-products (fish meal, oil); and it ensures food safety and quality standards (hygiene, HACCP) needed for wider trade.', null, '[{"point": "a) Drying: removing water (to below ~15-25%) by sun, air or mechanical driers lowers water activity so bacteria and enzymes cannot act", "marks": 2.5}, {"point": "a) Smoking: heat dries the fish and smoke deposits antimicrobial and antioxidant compounds (phenols, formaldehyde, acids); cold vs hot smoking; adds flavour/ colour", "marks": 2.5}, {"point": "b) Importance: prevents spoilage and post-harvest loss, extends shelf life, allows storage and transport to distant markets", "marks": 2}, {"point": "b) Adds value and income, food and nutrition security in lean seasons, new products, uses by-products, food safety/ quality standards and trade", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Fishery Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2020-case1', 5, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II

1. Environmental impacts in aquaculture may be a consequence of poor planning, inappropriate site selection and inappropriate management. Discuss all of the issues identified below in terms of the potential negative impacts they present to the environment and the management strategies that can be adopted to mitigate these issues.
a) Waste water effluent. (5 marks)
b) Escapees. (5 marks) (10 marks)', 'a) Waste water effluent: farm effluent carries uneaten feed, faeces, dissolved nutrients (ammonia, nitrogen, phosphorus), suspended solids and residues of chemicals and drugs. Released untreated, it causes eutrophication and algal blooms, oxygen depletion, siltation of stream beds, toxicity to wild fish and invertebrates and conflicts with downstream water users. Mitigation: careful site selection and stocking within carrying capacity; good feed management (high-quality, digestible feed, no overfeeding, low FCR); settling ponds and filters to remove solids; constructed wetlands or plants to absorb nutrients; integrated multi-trophic aquaculture or recirculating systems; responsible chemical use; effluent standards and monitoring.
b) Escapees: farmed fish escape through floods, broken nets or screens and careless handling. They can compete with wild fish for food and space, prey on them, interbreed and dilute the genetic fitness of wild stocks, spread diseases and parasites, and may establish invasive populations (e.g. exotic carps or trout in native rivers). Mitigation: secure pond and cage design (strong nets, screens on inlets and outlets, flood-proof embankments), regular inspection and maintenance, careful handling during transfers, farming native species or sterile (triploid) or monosex stock, escape reporting and recapture plans, and regulations on introductions.', null, '[{"point": "a) Impacts: nutrients (N, P), organic matter, solids, chemicals/ drugs -> eutrophication, oxygen depletion, algal blooms, harm to downstream users", "marks": 2.5}, {"point": "a) Mitigation: good feed management (low FCR, digestible feed), settling ponds, biofilters/ wetlands, IMTA, RAS, effluent standards and monitoring, site selection", "marks": 2.5}, {"point": "b) Impacts: competition, predation, interbreeding/ genetic dilution of wild stocks, disease transfer, establishment of invasive populations", "marks": 2.5}, {"point": "b) Mitigation: secure pond/ cage design and screens, maintenance, culture of native/ sterile (triploid, monosex) fish, contingency/ recapture plans, regulation", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Fishery Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2020-case2', 1, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II

1. Environmental impacts in aquaculture may be a consequence of poor planning, inappropriate site selection and inappropriate management. Discuss all of the issues identified below in terms of the potential negative impacts they present to the environment and the management strategies that can be adopted to mitigate these issues.
c) Parasite transmission between wild and farmed organisms. (5 marks)
d) Low-value wild fish as the protein source of manufactured diets. (5 marks) (10 marks)', 'c) Parasite transmission: farms hold many fish close together, so parasites and pathogens multiply and can spill over to wild fish living or migrating nearby (e.g. sea lice from salmon cages on wild salmon), while wild fish can also bring parasites into farms. Moving live fish between regions can introduce new pathogens (e.g. Gyrodactylus salaris, whirling disease). Mitigation: health certification and quarantine of stock, disease-free seed, moderate stocking density, good water quality, fallowing and single-year-class stocking, regular monitoring and prompt treatment with approved methods, locating farms away from wild fish spawning and migration routes, and national biosecurity rules.
d) Low-value wild fish in feeds: many manufactured feeds use fishmeal and fish oil made from small pelagic or ''trash'' fish. This puts pressure on wild stocks, removes food from the marine food web (seabirds, larger fish), may take cheap food fish away from poor people, and for carnivorous species more wild fish may go in than farmed fish comes out. Mitigation: replace fishmeal and fish oil with plant proteins (soybean, oil cakes), insect meal, algae, single-cell proteins and fish-processing by-products; improve feed efficiency; farm species low in the food chain such as carps and tilapia; and use fishmeal certified from sustainable fisheries.', null, '[{"point": "c) Impacts: high farm density amplifies parasites/ pathogens (e.g. sea lice, Gyrodactylus, whirling disease) which spill back to wild fish; introduction of exotic pathogens with stock movement", "marks": 2.5}, {"point": "c) Mitigation: health screening and quarantine, certified disease-free seed, lower densities, fallowing, treatment and monitoring, siting away from wild migration routes, biosecurity laws", "marks": 2.5}, {"point": "d) Impacts: fishmeal/ fish oil from wild ''trash'' fish puts pressure on wild stocks, competes with human food for the poor, fish-in fish-out ratio, ecosystem effects", "marks": 2.5}, {"point": "d) Mitigation: alternative proteins (soybean, insect meal, algae, single-cell protein, by-products), better feed efficiency, farming low-trophic species (carps, tilapia), certified sustainable fishmeal", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Fishery Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2020-case2', 2, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II

2. Describe hatchery culture of Indian Major Carps, including the general protocols used for brood-stock conditioning, breeding and fish fry rearing. (15 marks)', 'Indian major carps (rohu, catla, mrigal) do not breed in still ponds, so seed is produced by induced breeding in hatcheries. 1. Broodstock conditioning: select healthy, well-shaped fish 2-3 years old (1-3 kg); keep species in separate brood ponds at moderate density (about 1,500-2,000 kg/ha); feed a protein-rich diet (rice bran and oil cake or pellets about 25-30% protein) at 1-2% body weight; keep good water quality, for several months before the monsoon breeding season. 2. Breeding: choose ripe females (soft, round belly, swollen reddish vent) and males (milt oozes on gentle pressure); usual ratio 1 female : 2 males by number. Inject carp pituitary extract (females two doses, e.g. 2-3 mg/kg then 5-8 mg/kg about 6 hours later; males one dose) or a single dose of a synthetic hormone such as Ovaprim/ Ovatide (about 0.3-0.5 ml/kg for females, less for males), intramuscularly near the dorsal fin. Release sets into breeding hapas or a circular spawning pool with a gentle water current; spawning occurs in about 6-8 hours, and eggs swell with water. 3. Incubation: collect fertilised eggs, estimate fertilisation rate, and incubate in hatching jars or circular hatchery tanks with steady upwelling water; at 26-30 °C hatching takes about 14-24 hours. The yolk-sac larvae (''spawn'') absorb their yolk in about 2-3 days and then start feeding. 4. Fry rearing: prepare nursery ponds - drain or poison to remove predatory and weed fish, remove aquatic weeds and insects, lime, and fertilise with manure to raise plankton; stock spawn densely and feed finely powdered rice bran and oil cake; after about 15-20 days they become fry (about 20-25 mm). Fry are thinned and moved to rearing ponds at lower density to grow to fingerlings (about 100 mm) in 2-3 months for stocking grow-out ponds.', null, '[{"point": "Broodstock conditioning: select healthy 2-3 year fish, separate brood ponds, moderate density, protein-rich feed (25-30%), good water quality, months before monsoon breeding", "marks": 4}, {"point": "Breeding: maturity signs, sex ratio, hormone (carp pituitary extract or Ovaprim/ Ovatide) doses and timing; spawning in hapas/ circular pools; ovulation in 6-8 h", "marks": 4}, {"point": "Incubation and hatching: hatching jars/ circular hatchery with water flow, hatching ~14-24 h at 26-30 °C; yolk absorption 2-3 days", "marks": 3}, {"point": "Fry rearing: nursery pond preparation (draining, liming, predator/ weed removal, manuring for plankton), stocking spawn, feeding (rice bran + oil cake), 15-20 days to fry; rearing to fingerlings", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Fishery Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2020-case2', 3, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II

3. As a fishery officer, you are responsible for coordinating fish seed (fry/fingerling) distribution and transportation from fish seed center to fish farmers.
a) List two systems of live fish transport and explain their principle. (5 marks)
b) Explain the factors that affect live fish transport. (10 marks) (15 marks)', 'a) (1) Open system: fish are carried in open containers - traditional earthen or aluminium pots (handis), drums, or tanks on trucks - and oxygen is supplied by splashing, changing the water, or aerators/ oxygen cylinders. Suitable for short trips and larger fish. (2) Closed system: fish are packed in sealed polythene bags filled about one-third with clean water and two-thirds with pure oxygen, tied tightly and placed in cartons or boxes (sometimes with ice). The oxygen above the water dissolves as needed; this is the common method for fry and fingerlings over long distances.
b) Factors affecting live fish transport: (1) Temperature - higher temperature raises metabolism, oxygen demand and waste production; cool water (adding ice, travelling early morning or at night) reduces stress. (2) Dissolved oxygen - must stay high; depends on packing density and duration. (3) Accumulation of metabolic wastes - ammonia and carbon dioxide build up and lower pH; starving fish for 24-48 hours before packing reduces wastes, and buffers or zeolite may be used. (4) Packing density - too many fish per litre quickly uses up oxygen. (5) Duration and distance of the journey and the road conditions. (6) Species, size and condition - healthy, conditioned (hardened) fish survive better; some species are more sensitive. (7) Handling stress and injury during netting and packing; mild anaesthetics or salt (about 0.1-0.3%) can reduce stress. (8) Water quality at source and destination - fish must be acclimatised slowly (floating bags, mixing water) to avoid temperature or pH shock when released.', null, '[{"point": "a) Open system: fish in open containers (handi, drums, tanks) with water exchange/ aeration, agitation for oxygen; short distances", "marks": 2.5}, {"point": "a) Closed system: sealed polythene bags filled 1/3 water and 2/3 pure oxygen, packed in cartons; long distances; fish rely on the oxygen inside", "marks": 2.5}, {"point": "b) Water quality: temperature (cool water lowers metabolism), dissolved oxygen, ammonia and CO2 build-up, pH", "marks": 3}, {"point": "b) Fish condition: species, size/ age, health; conditioning/ starving 24-48 h before transport", "marks": 3}, {"point": "b) Loading density and duration/ distance; handling stress and injury; use of anaesthetics, salt; acclimatisation on release", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Fishery Science", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2020-case2', 4, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Producing all-female progeny by activating eggs with genetically inactivated (UV-irradiated) sperm, followed by a shock to restore diploidy, is called', null, 'In gynogenesis all inheritance is maternal; in species where females are XX the offspring are all female.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'hybridisation', false, 1), ('B', 'triploidy induction', false, 2), ('C', 'gynogenesis', true, 3), ('D', 'androgenesis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In carps and catfishes (Ostariophysi), the Weberian ossicles transmit sound vibrations from the swim bladder to the', null, 'The Weberian apparatus links the swim bladder to the inner ear, improving hearing.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'inner ear', true, 1), ('B', 'olfactory organ', false, 2), ('C', 'lateral line', false, 3), ('D', 'gills', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the von Bertalanffy growth equation, the parameter L∞ (L-infinity) stands for', null, 'L∞ is the mean asymptotic length; K is the growth coefficient and t0 the theoretical age at zero length.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the asymptotic length the fish would reach if it grew indefinitely', true, 1), ('B', 'the growth rate constant', false, 2), ('C', 'the length at hatching', false, 3), ('D', 'the length at first maturity', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a well-fertilised fish pond, dissolved oxygen is usually lowest', null, 'Respiration continues all night without photosynthesis, so oxygen falls to its lowest at dawn.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'in the early afternoon', false, 1), ('B', 'just before dawn', true, 2), ('C', 'at sunset', false, 3), ('D', 'at midday', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A Secchi disc is used in fish ponds to measure', null, 'The depth at which the disc disappears shows transparency; about 30-40 cm suits a productive carp pond.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'dissolved oxygen', false, 1), ('B', 'pH', false, 2), ('C', 'water transparency (plankton density)', true, 3), ('D', 'water hardness', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The toxicity of total ammonia to fish increases when', null, 'Higher pH and temperature shift ammonium (NH4+) to the toxic un-ionised form (NH3).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'temperature falls', false, 1), ('B', 'pH falls', false, 2), ('C', 'dissolved oxygen rises', false, 3), ('D', 'pH and temperature rise', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Argulus, an external parasite of carps, is commonly called the', null, 'Argulus is a branchiuran crustacean (fish louse); Lernaea is the anchor worm.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'fish louse', true, 1), ('B', 'white spot parasite', false, 2), ('C', 'gill fluke', false, 3), ('D', 'anchor worm', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Feed conversion ratio (FCR) in aquaculture is calculated as', null, 'FCR = feed given / weight gain; a lower FCR means more efficient feeding.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'protein in feed divided by protein in fish', false, 1), ('B', 'weight gained divided by feed given', false, 2), ('C', 'weight of feed given divided by weight gained by the fish', true, 3), ('D', 'number of fish harvested divided by number stocked', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following requires the highest percentage of protein in its diet?', null, 'Carnivorous trout fry need about 45-50% protein; carps need roughly 25-35%.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Adult silver carp', false, 1), ('B', 'Adult common carp', false, 2), ('C', 'Adult grass carp', false, 3), ('D', 'Rainbow trout fry', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In composite fish culture, which species is stocked mainly to feed on aquatic weeds (macrophytes)?', null, 'Grass carp eats aquatic plants; silver carp feeds on phytoplankton, catla on zooplankton at the surface, mrigal at the bottom.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Silver carp', false, 1), ('B', 'Grass carp', true, 2), ('C', 'Mrigal', false, 3), ('D', 'Catla', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Mrigal (Cirrhinus mrigala) in a composite carp pond is a', null, 'Mrigal feeds on detritus and benthic organisms at the pond bottom.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'column feeder on weeds', false, 1), ('B', 'bottom feeder', true, 2), ('C', 'surface feeder', false, 3), ('D', 'predator', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A purse seine catches fish by', null, 'Purse seines are surrounding nets: a purse line closes the bottom like a drawstring bag.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'entangling fish by the gills', false, 1), ('B', 'attracting fish to baited hooks', false, 2), ('C', 'towing a bag-shaped net along the bottom', false, 3), ('D', 'encircling a school and closing the bottom of the net', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Scombroid (histamine) poisoning from fish such as tuna and mackerel is caused by', null, 'Bacteria convert free histidine to histamine when fish are kept warm; ciguatera is the dinoflagellate toxin.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N13', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'parasitic worms in raw fish', false, 1), ('B', 'a toxin from dinoflagellates eaten by reef fish', false, 2), ('C', 'bacterial breakdown of histidine in poorly chilled fish', true, 3), ('D', 'heavy metals in fish flesh', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The FAO Code of Conduct for Responsible Fisheries was adopted in', null, 'Adopted by the FAO Conference on 31 October 1995; it is voluntary and covers fisheries and aquaculture.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: FAO, Code of Conduct for Responsible Fisheries https://www.fao.org/iuu-fishing/international-framework/code-of-conduct-for-responsible-fisheries/en/"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N14', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2002', false, 1), ('B', '1982', false, 2), ('C', '2015', false, 3), ('D', '1995', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Gill nets catch fish mainly by', null, 'Gill nets are passive gears; mesh size decides the size of fish caught, making them size-selective.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N15', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'fish getting caught by the gill covers or entangled in the meshes', true, 1), ('B', 'scooping fish from below', false, 2), ('C', 'surrounding a school of fish', false, 3), ('D', 'trapping fish behind a non-return valve', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N15';
update public.questions set flagged = true, flag_note = 'Uncertain fact: the subject expert must check the answer before publishing.' where id in (select id from me_q where key in ('C1Q4'));
insert into public.question_appearances (question_id, year, note) select q.id, 2020, 'Also asked in BCSE 2020 Main Examination, Technical Paper III, Fishery Science (2020 MCQ 1)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2023' and strpos(q.stem, 'What are the objectives of fisheries management?') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2020, 'Also asked in BCSE 2020 Main Examination, Technical Paper III, Fishery Science (2020 MCQ 2)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2023' and strpos(q.stem, 'When more than single species of fish is cultured at a time') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2020, 'Also asked in BCSE 2020 Main Examination, Technical Paper III, Fishery Science (2020 MCQ 3)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2023' and strpos(q.stem, 'Sharks belong to which class of fish?') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2020, 'Also asked in BCSE 2020 Main Examination, Technical Paper III, Fishery Science (2020 MCQ 4)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2023' and strpos(q.stem, 'What term is used for microscopic organisms that float near') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2020, 'Also asked in BCSE 2020 Main Examination, Technical Paper III, Fishery Science (2020 MCQ 5)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2023' and strpos(q.stem, 'What does the catch per unit effort (CPUE) data provide a measure of?') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2020, 'Also asked in BCSE 2020 Main Examination, Technical Paper III, Fishery Science (2020 MCQ 6)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2023' and strpos(q.stem, 'Among the listed fish species, which one primarily acts as a scavenger?') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2020, 'Also asked in BCSE 2020 Main Examination, Technical Paper III, Fishery Science (2020 MCQ 7)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2023' and strpos(q.stem, 'In the context of disease in fish, which of the following represents') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2020, 'Also asked in BCSE 2020 Main Examination, Technical Paper III, Fishery Science (2020 MCQ 8)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2023' and strpos(q.stem, 'What is the major osmoregulatory organ in fishes?') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2020, 'Also asked in BCSE 2020 Main Examination, Technical Paper III, Fishery Science (2020 MCQ 13)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2023' and strpos(q.stem, 'What is the scientific name of Golden Mahseer?') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2020, 'Also asked in BCSE 2020 Main Examination, Technical Paper III, Fishery Science (2020 MCQ 15)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2023' and strpos(q.stem, 'What does MSY stand for in fisheries management?') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2020, 'Also asked in BCSE 2020 Main Examination, Technical Paper III, Fishery Science (2020 MCQ 26)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2023' and strpos(q.stem, 'What is the most modern method of fish preservation?') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2020, 'Also asked in BCSE 2020 Main Examination, Technical Paper III, Fishery Science (2020 MCQ 29)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2023' and strpos(q.stem, 'What fish species can be used for biological control of mosquitoes?') > 0 on conflict do nothing;
commit;

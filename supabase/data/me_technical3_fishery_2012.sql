-- ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'fishery-science', 'Fishery Science' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'fishery') is null then raise exception 'unknown specialisation fishery'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Carps fall under the family:', null, 'Carps (common carp, rohu, catla, silver and grass carp, mahseer) belong to the family Cyprinidae, the largest freshwater fish family.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Centrarchidae', false, 1), ('B', 'Cottidae', false, 2), ('C', 'Clupeidae', false, 3), ('D', 'Cyprinidae', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Trouts fall under the family:', null, 'Trout, salmon and char belong to the family Salmonidae (adipose fin, cold, well-oxygenated water).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sciaenidae', false, 1), ('B', 'Esocidae', false, 2), ('C', 'Salmonidae', true, 3), ('D', 'Anguillidae', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Schizothorax sp. commonly known as Snow Trout fall under the family:', null, 'Snow trouts (Schizothorax) are cyprinids, not true trouts; the name comes from their trout-like shape and cold-water habitat.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cichlidae', false, 1), ('B', 'Cyprinidae', true, 2), ('C', 'Odacidae', false, 3), ('D', 'Salmonidae', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Large amounts of mucus in a diseased fish is a sign of:', null, 'Excess mucus (a greyish-blue film) is the typical response of the skin and gills to external parasites such as Ichthyobodo, Trichodina, Chilodonella and gill flukes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Viral infection', false, 1), ('B', 'Parasitic infection', true, 2), ('C', 'Temperature stress', false, 3), ('D', 'Bacterial infection', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Indian major carps usually spawn in:', null, 'Indian major carps spawn during the monsoon in shallow, newly flooded areas next to rivers (bundh-like conditions); they do not build nests.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Self-created nests', false, 1), ('B', 'Winter when water level is lowest', false, 2), ('C', 'Mid river where the water current is strongest', false, 3), ('D', 'Inundated areas adjoining river banks', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Amongst different climatic regions the maximum number of fish species occur in:', null, 'Fish species richness is highest in the tropics (e.g. the Amazon, Congo and Mekong basins), with warm temperatures and diverse habitats.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tropical regions', true, 1), ('B', 'Temperate regions', false, 2), ('C', 'Sub tropical regions', false, 3), ('D', 'Montane regions', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Based on water depth zonations, the maximum number of fish species occur in the Epipelagic zone due to:', null, 'The epipelagic (sunlit, 0-200 m) zone has photosynthesis and the highest primary productivity, so it supports the most species.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'High productivity', true, 1), ('B', 'Low water current', false, 2), ('C', 'Low water temperature', false, 3), ('D', 'High water current', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following does not comply with anesthetics requirement of fish?', null, 'Fish are poikilotherms: their body temperature follows the water, so maintaining body temperature is not a requirement of a fish anaesthetic.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Should induce anesthesia rapidly with minimum hyperactivity or stress', false, 1), ('B', 'Should be able to maintain the body temperature at a constant state', true, 2), ('C', 'Should be able to maintain the animal in the chosen state', false, 3), ('D', 'Should be effective at low doses; toxic dose should greatly exceed the effective dose', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Rate of effectiveness of anesthesia in fish is not related to:', null, 'Uptake of an anaesthetic depends on the fish (gill area per body weight, metabolic rate, fat content) and the drug (fat solubility); turbidity has no direct effect.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Turbidity', true, 1), ('B', 'Gill area to body weight ratio', false, 2), ('C', 'Fat solubility', false, 3), ('D', 'Metabolic rates', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a non-chemical method of inducing anesthesia in fish?', null, 'Electro-anaesthesia uses an electric current; quinaldine, clove oil (eugenol) and carbon dioxide are chemicals.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Carbon dioxide', false, 1), ('B', 'Clove Oil', false, 2), ('C', 'Electro-anesthesia', true, 3), ('D', 'Quinaldine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is the causative agent of "whirling disease"?', null, 'Whirling disease of salmonids is caused by the myxozoan parasite Myxosoma (now Myxobolus) cerebralis, which damages cartilage and causes tail-chasing and black tail.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Argulus sp.', false, 1), ('B', 'Myxosoma cerebralis', true, 2), ('C', 'Ichthyoptherius multifilis', false, 3), ('D', 'Vibrio anguillarum', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is the causative agent of "channel catfish virus"?', null, 'Channel catfish virus disease is caused by Ictalurid herpesvirus 1, a herpesvirus that kills young channel catfish in warm water.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ether stable virus', false, 1), ('B', 'Blood cell virus', false, 2), ('C', 'Herpesvirus', true, 3), ('D', 'Rhabdovirus', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hormone for hypophysation of fish for breeding is prepared from:', null, 'Hypophysation uses pituitary gland extract (gonadotropins) from donor fish to induce ovulation and spawning.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Testes', false, 1), ('B', 'Pituitary gland', true, 2), ('C', 'Ovaries', false, 3), ('D', 'Thymus gland', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is an injection site for hormone during hypophysation?', null, 'The usual site is intramuscular, in the dorsal muscle just below the dorsal fin (above the lateral line); intraperitoneal injection is given at the base of the pectoral fin.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'In the dorsal fin', false, 1), ('B', 'In the muscle below dorsal fin', true, 2), ('C', 'Inside the gills', false, 3), ('D', 'In the pectoral fin', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The scientific name for Common Carp is:', null, 'Common carp is Cyprinus carpio; Aristichthys nobilis is bighead, Hypophthalmichthys molitrix silver carp and Ctenopharyngodon idella grass carp.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hypophthalmichthys molitrix', false, 1), ('B', 'Ctenopharyngodon idella', false, 2), ('C', 'Aristichthys nobilis', false, 3), ('D', 'Cyprinus carpio', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not a fish processing technology?', null, 'De-scaling is a cleaning/ dressing step before processing; drying, freezing and brining are processing (preservation) technologies.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'De-scaling', true, 1), ('B', 'Freezing', false, 2), ('C', 'Drying', false, 3), ('D', 'Brining', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hydropower dams does not cause one of the following:', null, 'Dams fragment rivers, block migration and change flow and temperature, which affects growth; they do not by themselves add pollutants.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Block fish migration', false, 1), ('B', 'River fragmentation', false, 2), ('C', 'Increase pollution', true, 3), ('D', 'Affect fish growth', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which fish display prominent iridescent reflecting rose-colored band on the later side during breeding season?', null, 'Rainbow trout (Oncorhynchus mykiss) have a pink to red iridescent lateral band, brightest in spawning males.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Aristichthys nobilis', false, 1), ('B', 'Labeo rohita', false, 2), ('C', 'Oncorhynchus mykiss', true, 3), ('D', 'Catla catla', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which reagent is administered to check for egg fertility in artificial fertilization of trout after 24 hours?', null, 'A dilute (about 10%) acetic acid clearing solution makes the egg shell and yolk clear so the developing blastodisc of fertile eggs can be seen.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sulfadimethoxine', false, 1), ('B', 'Chloramine-T', false, 2), ('C', 'Benzalkonium', false, 3), ('D', 'Glatial Acetic Acid', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not a symptom of Bacterial Gill Disease?', null, 'Bacterial gill disease causes fish to swim at the surface or in the water inlet, with flared (distended) opercula and swollen, inflamed gills; circling is not a sign.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fish swims in circles', true, 1), ('B', 'Fish swim near the surface', false, 2), ('C', 'Fish have distended opercles', false, 3), ('D', 'Gills appear inflamed', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not a passive capture gear for fishing?', null, 'A cast net is actively thrown over the fish (an active, falling gear); trap, gill and trammel nets are set and fish swim into them (passive).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Trap nets', false, 1), ('B', 'Gill nets', false, 2), ('C', 'Trammel nets', false, 3), ('D', 'Cast nets', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not an active fishing gear?', null, 'A minnow trap is a passive gear; seines, dredges and electrofishing gear are actively operated.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Minnow trap', true, 1), ('B', 'Dredges', false, 2), ('C', 'Electrofishing gear', false, 3), ('D', 'Seines', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following does not involve lethal sampling of fish to collect data for monitoring purposes?', null, 'Scales can be taken from a live fish (for age and growth) without killing it; liver, gonad and tissue weights need the fish to be killed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Liver weight', false, 1), ('B', 'Scale samples', true, 2), ('C', 'Gonad weight', false, 3), ('D', 'Tissue samples', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Allowable growth rate in fish is not determined by:', null, 'Genetic makeup sets the growth rate potential; the allowable (actual) growth rate is limited by temperature, oxygen, and feed quality and quantity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Feed quantity', false, 1), ('B', 'Feed quality', false, 2), ('C', 'Genetic makeup', true, 3), ('D', 'Water temperature', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not an effect of increasing feed?', null, 'More feed means more waste and respiration, so ammonia, carbon dioxide and nitrate rise and dissolved oxygen falls.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Increased carbon di oxide', false, 1), ('B', 'Increased nitrate', false, 2), ('C', 'Increased ammonia', false, 3), ('D', 'Increased dissolved oxygen', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define the following terms:
(i) Passive Fishing Gears
(ii) Active Fishing Gears
(iii) Anesthetics
(iv) Hypophysation', '(i) Passive fishing gears are gears that stay in one place while the fish move to them and get caught by entangling, gilling or entering a trap; the fisher does not chase the fish. Examples are gill nets, trammel nets, fyke and trap nets, pots, and set long lines. They are cheap and selective by mesh size but depend on fish movement. (ii) Active fishing gears are gears that are moved by the fisher or a vessel to chase, surround or scoop up the fish. Examples are seine nets (drag and purse seines), trawls, dredges, cast nets and electrofishing gear. They catch fish whether or not the fish are moving. (iii) Anesthetics are chemical or physical agents that produce a reversible loss of sensation, reflexes and movement in fish. They are used to reduce stress and injury during handling, weighing, tagging, stripping in hatcheries, surgery and transport. Common examples are MS-222 (tricaine methanesulfonate), benzocaine, clove oil (eugenol), 2-phenoxyethanol, carbon dioxide, and physical methods such as cooling and electro-anaesthesia. (iv) Hypophysation is the technique of inducing fish to breed in captivity by injecting extract of the pituitary gland (hypophysis) from donor fish, or synthetic hormones such as Ovaprim, into ripe brood fish. The gonadotropins cause final maturation, ovulation and spermiation, so eggs and milt can be released naturally or stripped. It is widely used for Indian and Chinese carps, which do not spawn in ponds.', null, '[{"point": "Passive fishing gears: stationary gears that the fish move into themselves (gill nets, trammel nets, traps, fyke nets, hooks and lines set out); examples", "marks": 1.25}, {"point": "Active fishing gears: gears that are moved to chase or surround the fish (seines, trawls, cast nets, dredges, electrofishing); examples", "marks": 1.25}, {"point": "Anesthetics: chemical or physical agents that cause reversible loss of sensation/ mobility, used to handle, transport, mark or spawn fish with less stress (MS-222, clove oil, benzocaine, CO2)", "marks": 1.25}, {"point": "Hypophysation: induced breeding by injecting pituitary gland extract (or synthetic hormones) into mature brood fish to cause ovulation/ spermiation and spawning", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write short notes on the following:

a) Propagation of Common Carp (2 marks)', 'a) Common carp (Cyprinus carpio) is the easiest carp to breed because it spawns naturally in still water. Healthy brood fish (1-3 kg, 2+ years) are selected in spring, males and females kept apart, then released (about 1 female to 2 males) into a small, clean spawning pond (Dubisch or Hofer pond) or a cemented tank containing egg-laying substrates such as kakabans, aquatic weeds or nylon mats, when the water is above about 18-20 °C. The sticky eggs attach to the substrate and hatch in about 2-3 days; the substrate with eggs can be moved to hatching tanks to protect eggs from being eaten. In hatcheries, common carp can also be induced with pituitary extract or Ovaprim and stripped, the adhesiveness removed with clay suspension or tannin, and the eggs hatched in Zuger jars. The hatchlings start feeding after 3-4 days and are moved to nursery ponds.', null, '[{"point": "Breeds naturally in ponds; brood fish selected and sexes separated; spawning in small spawning (Dubisch/ Hofer) ponds or tanks with kakabans/ aquatic weeds as egg substrate, temperature above about 18 °C; adhesive eggs hatch in 2-3 days", "marks": 1}, {"point": "Ratio of about 1 female : 2 males; can also be induced with pituitary/ Ovaprim and stripped (eggs made non-sticky with clay/ milk/ tannin) and hatched in jars; spawn/ fry moved to nursery ponds", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2012-s2', 1, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write short notes on the following:

b) Propagation of Chinese Major Carps (1.5 marks)', 'b) The Chinese major carps (silver carp, bighead carp and grass carp) mature in ponds but do not spawn there because they need flowing river water. They are propagated by induced breeding: well-conditioned brood fish are selected by the soft, swollen belly of females and oozing milt of males, then injected with carp pituitary extract, HCG or synthetic hormone (Ovaprim/ LHRH analogue), usually a small priming dose and a resolving dose 6 hours apart. They spawn in circular breeding tanks with water current or are stripped. The semi-buoyant eggs swell greatly and are hatched in flowing water (circular Chinese hatcheries or jars) in about 24-36 hours at 22-26 °C.', null, '[{"point": "Silver, bighead and grass carp do not spawn in ponds (need river current); induced breeding: conditioned brood fish injected with pituitary extract/ HCG/ Ovaprim in two doses", "marks": 0.75}, {"point": "Stripping and dry fertilisation, or spawning in circular tanks; semi-buoyant eggs hatched in flowing water (Chinese hatchery, jars) in about 24-36 h", "marks": 0.75}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2012-s2', 2, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write short notes on the following:

c) Propagation of Indian Major Carps (1.5 marks)', 'c) The Indian major carps (catla, rohu and mrigal) also mature in ponds but do not spawn there; in nature they spawn in the monsoon in flooded river margins. In hatcheries they are bred during the monsoon (about June to August) by hypophysation or Ovaprim: females get two doses and males one. Injected fish are put in breeding hapas or circular cement tanks with a water shower, where they spawn within 6-8 hours. The non-adhesive eggs are collected and hatched in hatching hapas, jars or circular hatcheries in about 15-20 hours. After yolk absorption (about 3 days) the spawn are stocked in prepared nursery ponds.', null, '[{"point": "Catla, rohu and mrigal mature in ponds but do not spawn there; bred in monsoon (June-August) by hypophysation/ Ovaprim (female two doses, male one)", "marks": 0.75}, {"point": "Spawning in breeding hapa or circular tank; non-adhesive eggs hatched in hapa/ circular hatchery in 15-20 h; spawn reared in nursery ponds", "marks": 0.75}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2012-s2', 3, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'S2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write short notes on the following:

a) Propagation of Mahseer (2 marks)', 'a) Mahseers (golden mahseer Tor putitora, chocolate mahseer Neolissochilus hexagonolepis) are migratory game fish that spawn in clear, cool, fast streams with gravel and pebble beds, mainly in the monsoon and post-monsoon. They have low fecundity, large yolky eggs and slow growth, and their stocks have declined through overfishing, dams and habitat loss, so propagation is used for conservation. Ripe brood fish are caught from the wild or raised in ponds; eggs are stripped by gentle pressure on the belly (hormone may be used to synchronise ovulation) and fertilised by the dry method. The eggs are incubated in hatching trays or troughs with a steady flow of cool, well-oxygenated, silt-free water and hatch in about 3-4 days. The larvae live on the yolk for several days, then fry are fed and reared in nursery tanks before release for river ranching or stocking.', null, '[{"point": "Mahseer (Tor putitora, Neolissochilus) breed naturally in clear, cool, gravel-bed streams in monsoon/ post-monsoon; low fecundity, large yellow eggs, slow growth - hence threatened", "marks": 1}, {"point": "Hatchery propagation: wild/ farm brood fish stripped (dry method), with or without hormone; eggs incubated in trays/ troughs in flowing, cool, clean water (hatch in about 3-4 days); fry reared and used for ranching/ restocking", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2012-s3', 1, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write short notes on the following:

b) Transportation of fish (1.5 marks)', 'b) Fish seed and brood fish are moved live either in open systems (cans, drums, tanks in trucks with aeration or oxygen) or in closed systems (sealed polythene bags filled with about one-third water and two-thirds oxygen, packed in boxes). Fish are starved for a day before, handled gently, and transported cool and at the right density; salt or a light anaesthetic reduces stress. On arrival they are acclimatised slowly to the new water temperature and quality before release.', null, '[{"point": "Open system (containers, tanks with aeration) and closed system (sealed polythene bags with water and oxygen); conditioning/ starving before transport", "marks": 0.75}, {"point": "Factors: low temperature, density, oxygen, transport time, anaesthetics/ salt, careful acclimatisation (temperature and water) at release", "marks": 0.75}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2012-s3', 2, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write short notes on the following:

c) Impacts of hydropower dams (1.5 marks)', 'c) Hydropower dams block upstream and downstream migration (for example of mahseer and snow trout), fragment rivers into isolated stretches, flood spawning grounds, change the natural flow, sediment, temperature and oxygen downstream, and cause mortality in turbines and dewatered reaches. Mitigation includes fish ladders or passes, release of environmental flows, protecting tributaries, hatchery restocking, and environmental impact assessment and long-term monitoring.', null, '[{"point": "Block migration and fragment habitat, change flow regime and sediment, flooding of spawning grounds, temperature and oxygen changes downstream", "marks": 0.75}, {"point": "Mitigation: fish passes/ ladders, environmental flows, hatchery restocking, impact assessment and monitoring", "marks": 0.75}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2012-s3', 3, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'S3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'If you were a program manager of National Centre for Aquaculture-Gelephu, Sarpang, what would be your priorities and strategies for development of aquaculture in Bhutan to increase domestic fish production? (5 marks)', 'Bhutan produces far less fish than it consumes and imports most of it, so the main aim would be to raise domestic production in a sustainable way. My priorities and strategies would be: (1) Seed: increase and improve hatchery production of carp fingerlings (common, grass, silver carp and Indian major carps), maintain good brood stock, and distribute healthy seed on time to farmers in all dzongkhags, with satellite nurseries closer to farmers. (2) Feed: since imported feed is costly, promote local feed production and farm-made feeds using local by-products, and support small feed mills. (3) Farmer support and extension: train farmers and extension staff, set up demonstration ponds, give technical help and credit or subsidies for pond construction, and form farmer groups and cooperatives for inputs and marketing. (4) Technology and research: promote polyculture and integrated fish farming (with poultry, pigs, rice), suitable species for each climatic zone, and fish health, biosecurity and water quality management. (5) Marketing and policy: link farmers to markets, improve post-harvest handling and cold chain, keep a database of ponds and production, and work with the Department of Livestock and other agencies so that aquaculture is in national food self-sufficiency plans while protecting native fish and the environment.', null, '[{"point": "Priority on quality seed: strengthen hatchery production and timely, adequate supply of fingerlings and quality brood stock", "marks": 1}, {"point": "Affordable feed: promote local feed production/ farm-made feeds and feed mills", "marks": 1}, {"point": "Farmer support: training, extension, demonstration farms, credit/ subsidy for pond construction, farmer groups/ cooperatives", "marks": 1}, {"point": "Research and technology: suitable species and polyculture/ integrated farming for warm and cold areas, disease management and biosecurity", "marks": 1}, {"point": "Market and policy: marketing chain, cold storage, fish product quality, reduce imports, monitoring and planning (data on ponds and production)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
You are estimating population of fish in a farmers'' pond to collect data for fish production. You spent approximately 5 hours angling in the pond. In the initial visit, marked and released 20 fish. After 10 days, you went back to conduct a similar sampling and caught 15 fish among which 8 had their fins clipped.
Formula: N = (M + 1)(C + 1) / (R + 1)
N = population estimate in numbers of fish;
M = number of fish caught, marked and released in first sample;
C = total number of fish caught in second sample (unmarked + recaptures);
R = number of recaptures in second sample (of the fish marked and released in first sample).
The Poisson distribution table is shown in the figure.

(i) Calculate the catch per unit effort for first and second visits? (5 marks)
(ii) Using the given formula calculate the population of fish in the pond. (5 marks) (10 marks)', '(i) Catch per unit effort (CPUE) is the catch divided by the fishing effort, here angling hours. First visit: 20 fish caught in about 5 hours, so CPUE = 20/5 = 4 fish per hour. Second visit: the sampling was ''similar'', so the effort is taken as 5 hours again: CPUE = 15/5 = 3 fish per hour. CPUE is an index of relative abundance; the drop from 4 to 3 fish per hour suggests a small population, some removal, or fish that had become hook-shy after the first capture.

(ii) Using the Chapman (modified Petersen) formula: M = 20 fish marked and released, C = 15 fish caught in the second sample, R = 8 recaptures (fins clipped). N = (M + 1)(C + 1)/(R + 1) = (20 + 1)(15 + 1)/(8 + 1) = 21 × 16/9 = 336/9 = 37.3. The pond holds about 37 fish (assuming no mortality, recruitment, migration or tag loss between visits, and equal catchability of marked and unmarked fish).', null, '[{"point": "(i) CPUE = catch / effort; first visit 20 fish / 5 h = 4 fish per hour (angler-hour)", "marks": 2.5}, {"point": "(i) Second visit (same 5 h effort) 15 fish / 5 h = 3 fish per hour; fall in CPUE suggests a small population/ some depletion or learned avoidance", "marks": 2.5}, {"point": "(ii) M = 20, C = 15, R = 8 correctly identified", "marks": 2}, {"point": "(ii) N = (21 × 16)/(8 + 1) = 336/9 = 37.3, about 37 fish", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2012-case1', 1, null, null, (select id from public.specialisations where code = 'fishery'), '/papers/me/tech3-fish-2012-poisson-table.png')
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
You are estimating population of fish in a farmers'' pond to collect data for fish production. You spent approximately 5 hours angling in the pond. In the initial visit, marked and released 20 fish. After 10 days, you went back to conduct a similar sampling and caught 15 fish among which 8 had their fins clipped.
Formula: N = (M + 1)(C + 1) / (R + 1)
N = population estimate in numbers of fish;
M = number of fish caught, marked and released in first sample;
C = total number of fish caught in second sample (unmarked + recaptures);
R = number of recaptures in second sample (of the fish marked and released in first sample).
The Poisson distribution table is shown in the figure.

(iii) Using the formula above and Poisson distribution tables below, find the upper and lower limit of estimated fish in the pond. (5 marks)', 'Because R is small, the confidence limits come from the Poisson table: for R = 8 the lower limit is 3.4 and the upper limit 15.8. These values replace R in the formula. The larger R gives the smaller population: lower limit of N = (21 × 16)/(15.8 + 1) = 336/16.8 = 20 fish. The smaller R gives the larger population: upper limit of N = 336/(3.4 + 1) = 336/4.4 = 76.4, about 76 fish. So the pond population is estimated at 37 fish, with 95% confidence limits of about 20 to 76 fish. (In practice at least 27 different fish were seen - 20 marked plus 7 unmarked in the second catch - so the true lower bound is 27.)', null, '[{"point": "For R = 8, read the Poisson 95% limits: lower 3.4, upper 15.8", "marks": 2}, {"point": "Lower limit of N uses the upper R value: 336/(15.8 + 1) = 336/16.8 = 20 fish", "marks": 1.5}, {"point": "Upper limit of N uses the lower R value: 336/(3.4 + 1) = 336/4.4 = 76 fish; so N is between about 20 and 76 (estimate 37)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2012-case1', 2, null, null, (select id from public.specialisations where code = 'fishery'), '/papers/me/tech3-fish-2012-poisson-table.png')
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
You are estimating population of fish in a farmers'' pond to collect data for fish production. You spent approximately 5 hours angling in the pond. In the initial visit, marked and released 20 fish. After 10 days, you went back to conduct a similar sampling and caught 15 fish among which 8 had their fins clipped.
Formula: N = (M + 1)(C + 1) / (R + 1)
N = population estimate in numbers of fish;
M = number of fish caught, marked and released in first sample;
C = total number of fish caught in second sample (unmarked + recaptures);
R = number of recaptures in second sample (of the fish marked and released in first sample).
The Poisson distribution table is shown in the figure.

(iv) Calculate and suggest a daily feeding program to the farmer based on the following assumptions: (15 marks)
(a) The pond water temperature is 11°C.
(b) The average weight of each fish is 150 grams.
(c) Use the answer in (ii) as the number of fishes.
(d) Feeding Chart as below:
Feeding chart (all values are in percent of body weight to be fed each day; temperature in degrees Celsius):
Nos. of Fish/KG | 3-5 °C | 5-7 °C | 7-9 °C | 9-10 °C | 11-12 °C
88 | 2.5 | 2.7 | 3 | 3.5 | 3.6
66 | 1.8 | 2.4 | 2.7 | 3.1 | 3.3
44 | 1.6 | 2 | 2.4 | 2.7 | 3
33 | 1.4 | 1.7 | 2.1 | 2.4 | 2.7
26 | 1.3 | 1.6 | 1.9 | 2 | 2
20 | 1.2 | 1.4 | 1.7 | 1.8 | 2.1
15 | 1.1 | 1.2 | 1.5 | 1.6 | 2
13 | 1 | 1.1 | 1.3 | 1.5 | 1.8
11 | 0.9 | 1 | 1.2 | 1.3 | 1.6
7 | 0.7 | 0.8 | 1 | 1.2 | 1.4
2 | 0.5 | 0.7 | 0.8 | 1 | 1.1
<2 | 0.4 | 0.5 | 0.7 | 0.8 | 0.9 (15 marks)', 'Step 1 - biomass: number of fish from (ii) = 37; average weight = 150 g. Total biomass = 37 × 150 = 5,550 g = 5.55 kg.
Step 2 - size class: fish per kg = 1000/150 = 6.7 fish/kg, so the nearest row in the chart is 7 fish/kg.
Step 3 - feeding rate: the water is 11 °C, which falls in the 11-12 °C column. For 7 fish/kg at 11-12 °C the chart gives 1.4% of body weight per day.
Step 4 - daily ration: 5.55 kg × 1.4/100 = 0.0777 kg, about 78 g of feed per day.
Step 5 - programme for the farmer: give about 78 g of good-quality pelleted feed (pellet size suited to 150 g fish) every day, divided into 2-3 meals, for example 26 g in the morning, 26 g at midday and 26 g in the afternoon, always at the same place and time, spreading it so all fish can eat. Watch the fish while feeding and reduce the ration if feed is left uneaten; do not feed when the water is very cold, when fish are stressed or oxygen is low. Weigh a sample of fish every 2 weeks and recalculate the ration from the new average weight and temperature (as fish grow, the percentage falls but the total amount rises). Keep a feeding record to work out the feed conversion ratio.', null, '[{"point": "Total biomass = 37 fish × 150 g = 5,550 g = 5.55 kg", "marks": 3}, {"point": "Fish per kg = 1000/150 ≈ 6.7, so use the row for 7 fish/kg", "marks": 3}, {"point": "At 11 °C use the 11-12 °C column: feeding rate 1.4% of body weight per day", "marks": 3}, {"point": "Daily feed = 5.55 kg × 1.4/100 = 0.078 kg ≈ 78 g per day", "marks": 3}, {"point": "Feeding programme: split into 2-3 meals (e.g. 3 × 26 g) at fixed times and places, suitable pellet size, watch feeding response, recalculate every 2 weeks as fish grow, reduce when temperature falls/ oxygen low", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2012-case1', 3, null, null, (select id from public.specialisations where code = 'fishery'), '/papers/me/tech3-fish-2012-poisson-table.png')
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
You are estimating population of fish in a farmers'' pond to collect data for fish production. You spent approximately 5 hours angling in the pond. In the initial visit, marked and released 20 fish. After 10 days, you went back to conduct a similar sampling and caught 15 fish among which 8 had their fins clipped.
Formula: N = (M + 1)(C + 1) / (R + 1)
N = population estimate in numbers of fish;
M = number of fish caught, marked and released in first sample;
C = total number of fish caught in second sample (unmarked + recaptures);
R = number of recaptures in second sample (of the fish marked and released in first sample).
The Poisson distribution table is shown in the figure.

(v) What is the calculated earning if the farmer was to sell all the fish at 800 grams considering that the farm gate price of fish is Nu. 100 per KG: (5 marks)', 'Number of fish = 37 (from ii). If every fish reaches 800 g, total harvest = 37 × 0.8 kg = 29.6 kg. At a farm gate price of Nu. 100 per kg, the earning = 29.6 × 100 = Nu. 2,960. This is the gross earning, assuming 100% survival; any mortality, and the cost of feed and seed, would reduce the farmer''s net income.', null, '[{"point": "Total harvest weight = 37 fish × 0.8 kg = 29.6 kg", "marks": 2.5}, {"point": "Earning = 29.6 kg × Nu. 100 = Nu. 2,960 (assuming all fish survive and are sold)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2012-case1', 4, null, null, (select id from public.specialisations where code = 'fishery'), '/papers/me/tech3-fish-2012-poisson-table.png')
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
You are estimating population of fish in a farmers'' pond to collect data for fish production. You spent approximately 5 hours angling in the pond. In the initial visit, marked and released 20 fish. After 10 days, you went back to conduct a similar sampling and caught 15 fish among which 8 had their fins clipped.
Formula: N = (M + 1)(C + 1) / (R + 1)
N = population estimate in numbers of fish;
M = number of fish caught, marked and released in first sample;
C = total number of fish caught in second sample (unmarked + recaptures);
R = number of recaptures in second sample (of the fish marked and released in first sample).
The Poisson distribution table is shown in the figure.

(vi) Discuss the types of feeding techniques in aquaculture systems; carp culture, trout culture and multi trophic aquaculture systems. (15 marks)', 'Feeding techniques in aquaculture include hand feeding (broadcasting feed over the water, which lets the farmer watch the fish), feeding trays or baskets placed at fixed points (to check consumption), bag feeding (perforated bags of dough hung in the pond), demand feeders (pendulum feeders the fish trigger themselves) and automatic or timer feeders that deliver set amounts. Good feeding uses the right ration (percentage of body weight from temperature and size), frequency, pellet size and records of feed conversion ratio.

Carp culture is mostly semi-intensive. The pond is limed and fertilised (cow dung, poultry manure, urea, single super phosphate) to produce plankton as natural food. Supplementary feed - traditionally rice bran and mustard or groundnut oil cake (1:1), now also pellets - is given at about 2-5% of body weight daily, as moist dough balls on trays, in perforated bags hung from poles, or broadcast. Grass carp are fed cut grass, aquatic weeds and vegetable leaves on a floating frame. In polyculture each species uses a different food niche: silver carp (phytoplankton), catla and bighead (zooplankton), rohu (column), mrigal and common carp (bottom detritus).

Trout culture is intensive in raceways or tanks with flowing water, and there is almost no natural food, so fish need complete, nutritionally balanced, high-protein (about 40-50%), high-energy extruded pellets. The daily ration is taken from feeding charts based on water temperature and fish size; fry are fed many times a day and larger fish 2-4 times, by hand or with demand or automatic feeders. Overfeeding is avoided because uneaten feed pollutes the water and lowers oxygen.

Integrated multi-trophic aquaculture (IMTA) combines fed species (fish given feed) with extractive species that use their wastes: filter feeders such as silver carp or mussels take up particles and plankton, detritus feeders such as mrigal, common carp or sea cucumbers use settled waste, and plants or seaweeds take up dissolved nutrients. In freshwater integrated farming, livestock (pigs, ducks, poultry) or rice fields provide manure that fertilises the pond and food for fish. Feeding therefore targets only the fed species, while the other species recycle the nutrients, reducing feed cost and pollution.', null, '[{"point": "General techniques: hand/ broadcast feeding, feeding trays/ baskets, bag feeding, demand feeders, automatic/ timer feeders; feeding rate, frequency and FCR", "marks": 3}, {"point": "Carp culture: semi-intensive - pond fertilisation for natural food (plankton) plus supplementary feed (rice bran + oil cake, 2-3% body weight) given as dough balls, in bags with holes or on trays; grass and vegetation for grass carp", "marks": 4}, {"point": "Trout culture: intensive - complete high-protein (40-50%) extruded pellets, by hand or demand/ automatic feeders several times a day, ration from temperature-size feeding charts", "marks": 4}, {"point": "Multi-trophic (IMTA/ integrated) systems: fed species given feed, while extractive species use wastes - filter feeders (silver carp, mussels), detritivores (mrigal, common carp), plants/ seaweeds; integration with livestock/ rice where manure feeds plankton", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2012-case1', 5, null, null, (select id from public.specialisations where code = 'fishery'), '/papers/me/tech3-fish-2012-poisson-table.png')
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
Question 1
You are a Geog extension officer promoting a commercial farm with polyculture system of carp culture. Assume that the stocking density is 5 fish per meter sq. in a subtropical climate. The commercial farmer has a land with adequate water supply that can accommodate 50 x 20 meter pond.
Species composition (percentage) with the lead species, and expected growth in 6 months:
Species | Grass Carp as lead | Common Carp as lead | Silver Carp as lead | Expected growth in 6 months (grams)
Grass Carp | 35% | 25% | 20% | 1000
Common Carp | 25% | 35% | 25% | 1000
Rohu | 10% | 10% | 10% | 250
Mirgal | 5% | 5% | 5% | 250
Silver Carp | 20% | 20% | 35% | 600
Catla | 5% | 5% | 5% | 600
Question 2
A fisheries entrepreneur requests you to design a trout rearing facility with capacity of 3,000 KG of rainbow trout per harvest.

Question 1 (a) Calculate the number of fish of each species that is recommended to be stocked in the pond if common carp was the lead species based on the given table. (14 marks)', 'Pond area = 50 m × 20 m = 1,000 m². At 5 fish per m², total stocking = 1,000 × 5 = 5,000 fish. With common carp as the lead species, the composition from the table is: grass carp 25% = 0.25 × 5,000 = 1,250; common carp 35% = 1,750; rohu 10% = 500; mrigal 5% = 250; silver carp 20% = 1,000; catla 5% = 250. Check: 1,250 + 1,750 + 500 + 250 + 1,000 + 250 = 5,000 fish (100%).', null, '[{"point": "Pond area = 50 × 20 = 1,000 m²; total fish = 1,000 × 5 = 5,000", "marks": 4}, {"point": "Common carp column used: grass carp 25% = 1,250; common carp 35% = 1,750; rohu 10% = 500", "marks": 5}, {"point": "Mrigal 5% = 250; silver carp 20% = 1,000; catla 5% = 250; total checks to 5,000 (100%)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 14,
    1512, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2012-case2', 1, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.5, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
Question 1
You are a Geog extension officer promoting a commercial farm with polyculture system of carp culture. Assume that the stocking density is 5 fish per meter sq. in a subtropical climate. The commercial farmer has a land with adequate water supply that can accommodate 50 x 20 meter pond.
Species composition (percentage) with the lead species, and expected growth in 6 months:
Species | Grass Carp as lead | Common Carp as lead | Silver Carp as lead | Expected growth in 6 months (grams)
Grass Carp | 35% | 25% | 20% | 1000
Common Carp | 25% | 35% | 25% | 1000
Rohu | 10% | 10% | 10% | 250
Mirgal | 5% | 5% | 5% | 250
Silver Carp | 20% | 20% | 35% | 600
Catla | 5% | 5% | 5% | 600
Question 2
A fisheries entrepreneur requests you to design a trout rearing facility with capacity of 3,000 KG of rainbow trout per harvest.

Question 1 (b) If the input cost was calculated at Nu. 24000, and carp fetches Nu. 60/KG in the market, what is the projected net income of the farmer after six months? (7 marks)', 'Expected production in 6 months (number × expected weight, assuming all fish survive): grass carp 1,250 × 1.0 kg = 1,250 kg; common carp 1,750 × 1.0 kg = 1,750 kg; rohu 500 × 0.25 kg = 125 kg; mrigal 250 × 0.25 kg = 62.5 kg; silver carp 1,000 × 0.6 kg = 600 kg; catla 250 × 0.6 kg = 150 kg. Total = 3,937.5 kg. Gross income = 3,937.5 kg × Nu. 60 = Nu. 236,250. Net income = gross income - input cost = 236,250 - 24,000 = Nu. 212,250. In practice survival is less than 100% (for example at 80% survival the harvest is 3,150 kg, gross Nu. 189,000 and net Nu. 165,000), so the farmer should plan for some losses.', null, '[{"point": "Production by species: grass carp 1,250 kg; common carp 1,750 kg; rohu 125 kg; mrigal 62.5 kg; silver carp 600 kg; catla 150 kg", "marks": 3}, {"point": "Total = 3,937.5 kg; gross income = 3,937.5 × 60 = Nu. 236,250", "marks": 2}, {"point": "Net income = 236,250 - 24,000 = Nu. 212,250 (assuming 100% survival; lower with mortality)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2012-case2', 2, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
Question 1
You are a Geog extension officer promoting a commercial farm with polyculture system of carp culture. Assume that the stocking density is 5 fish per meter sq. in a subtropical climate. The commercial farmer has a land with adequate water supply that can accommodate 50 x 20 meter pond.
Species composition (percentage) with the lead species, and expected growth in 6 months:
Species | Grass Carp as lead | Common Carp as lead | Silver Carp as lead | Expected growth in 6 months (grams)
Grass Carp | 35% | 25% | 20% | 1000
Common Carp | 25% | 35% | 25% | 1000
Rohu | 10% | 10% | 10% | 250
Mirgal | 5% | 5% | 5% | 250
Silver Carp | 20% | 20% | 35% | 600
Catla | 5% | 5% | 5% | 600
Question 2
A fisheries entrepreneur requests you to design a trout rearing facility with capacity of 3,000 KG of rainbow trout per harvest.

Question 1 (c) It was found after the pond excavation that there was leaking of water at various points. What are the recommendations that you would suggest to rectify the condition, and justify the proposed recommendations? (7 marks)', 'First find why the pond leaks: porous sandy or gravelly soil, dykes built of loose, uncompacted earth, holes made by crabs, rats or tree roots, or leaks around the inlet and outlet pipes. Recommendations: (1) Compact the pond bottom and dykes with a roller or rammer in thin, moist layers, because compaction closes soil pores and reduces seepage. (2) If the soil is sandy, put a clay core inside the dyke and spread a 15-30 cm layer of good clay over the bottom and inner slopes, then compact it; clay has very low permeability. (3) For very porous sites, use bentonite mixed into the top soil, or line the pond with polythene/ HDPE sheet covered with soil; gleying (a layer of animal manure and green matter covered with plastic or soil for a few weeks) also seals pores by microbial slime. (4) Repair or replace leaking pipes, fit anti-seep collars, fill animal burrows and remove roots. (5) Plant grass on dykes to stop erosion, then fill the pond slowly, keep it full (pore sealing improves with time and organic matter) and monitor the water level. These steps conserve water, keep the right depth for fish, prevent dyke collapse and reduce the cost of pumping.', null, '[{"point": "Find the cause: sandy/ porous soil, poorly compacted dykes, crab/ rat holes, roots, faulty inlet/ outlet pipes", "marks": 1.5}, {"point": "Compact the bottom and dykes in thin moist layers; build a clay core in the dyke and add a clay blanket (about 15-30 cm) to the bottom", "marks": 2}, {"point": "Use bentonite or a polythene/ HDPE liner for very porous soil; gleying (layer of manure/ organic matter under plastic) to seal pores", "marks": 2}, {"point": "Repair pipes and holes, plant grass on dykes, fill the pond slowly and monitor; justify each (reduces seepage, saves water, keeps level)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2012-case2', 3, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
Question 1
You are a Geog extension officer promoting a commercial farm with polyculture system of carp culture. Assume that the stocking density is 5 fish per meter sq. in a subtropical climate. The commercial farmer has a land with adequate water supply that can accommodate 50 x 20 meter pond.
Species composition (percentage) with the lead species, and expected growth in 6 months:
Species | Grass Carp as lead | Common Carp as lead | Silver Carp as lead | Expected growth in 6 months (grams)
Grass Carp | 35% | 25% | 20% | 1000
Common Carp | 25% | 35% | 25% | 1000
Rohu | 10% | 10% | 10% | 250
Mirgal | 5% | 5% | 5% | 250
Silver Carp | 20% | 20% | 35% | 600
Catla | 5% | 5% | 5% | 600
Question 2
A fisheries entrepreneur requests you to design a trout rearing facility with capacity of 3,000 KG of rainbow trout per harvest.

Question 2 (a) Calculate the raceway size needed for the rearing facility, and provide the design layout with a labeled diagram. Assume that the standard depth of water for the facility is 1.2 meters deep and stocking density is 20 KG/ cubic meter. (15 marks)', 'Calculation: water volume needed = biomass/ stocking density = 3,000 kg ÷ 20 kg/m³ = 150 m³. With a water depth of 1.2 m, the raceway surface area = 150 ÷ 1.2 = 125 m². A practical design is 4 parallel concrete raceways, each 16 m long × 2 m wide × 1.2 m water depth (4 × 38.4 = 153.6 m³, a little above the need, leaving a margin); raceways are usually long and narrow (length about 8-10 times the width) for good flow. One or two extra smaller tanks are useful for fry, grading and quarantine.
Design layout (labelled diagram): from the stream intake with a screen, water goes through a pipe to a settling/ sedimentation tank to remove silt, then to a header channel with valves feeding each raceway. Each raceway has an inlet with a screen at the upper end, a gentle slope, and an outlet with a dam board and screen at the lower end leading to a drain channel. The drain goes to an effluent settling pond before returning to the river. Around the raceways: a hatchery and nursery building, feed store, office and working platform, and fencing/ bird nets. The drawing should show water flow arrows from intake to outlet and the dimensions.', null, '[{"point": "Volume needed = 3,000 kg / 20 kg per m³ = 150 m³", "marks": 3}, {"point": "Area = 150 m³ / 1.2 m = 125 m²", "marks": 3}, {"point": "Practical layout: e.g. 4 raceways of 16 m × 2 m × 1.2 m (or length:width about 10:1), with spare/ fry tanks", "marks": 3}, {"point": "Labelled diagram: water source/ intake, settling tank, header channel, raceways in series/ parallel with screens and inlet/ outlet, drain, effluent settling pond, hatchery/ nursery, feed store", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2012-case2', 4, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
Question 1
You are a Geog extension officer promoting a commercial farm with polyculture system of carp culture. Assume that the stocking density is 5 fish per meter sq. in a subtropical climate. The commercial farmer has a land with adequate water supply that can accommodate 50 x 20 meter pond.
Species composition (percentage) with the lead species, and expected growth in 6 months:
Species | Grass Carp as lead | Common Carp as lead | Silver Carp as lead | Expected growth in 6 months (grams)
Grass Carp | 35% | 25% | 20% | 1000
Common Carp | 25% | 35% | 25% | 1000
Rohu | 10% | 10% | 10% | 250
Mirgal | 5% | 5% | 5% | 250
Silver Carp | 20% | 20% | 35% | 600
Catla | 5% | 5% | 5% | 600
Question 2
A fisheries entrepreneur requests you to design a trout rearing facility with capacity of 3,000 KG of rainbow trout per harvest.

Question 2 (c) List out some of the management techniques that can be used to prevent escape of farm fish into native river systems and their establishment from hatchery perspective as well as from farmers'' perspective. (7 marks)', 'From the hatchery side: fit fine screens on all inlets, outlets and overflows and check them daily; pass waste water through settling ponds with screens before it reaches the river; build secure walls, fences and bird nets; supply farmers with sterile (triploid, all-female) trout seed so that escapees cannot breed and establish; keep stock records, practise biosecurity and never release surplus or diseased fish into streams. From the farmers'' side: site ponds and raceways away from flood-prone river banks and build dykes higher than flood level; keep outlet screens in place and clean; handle, grade, harvest and transport fish carefully so none fall into channels; do not dump unwanted fish into rivers; and report any escape at once. Supporting measures are licensing and inspection by fisheries officials, training and awareness, and an emergency plan for floods and dyke failure, which together protect native species such as snow trout and mahseer from competition, predation and disease.', null, '[{"point": "Hatchery: screens/ meshes on inlets, outlets and overflows, effluent settling ponds, secure fences and bird nets, regular inspection", "marks": 2}, {"point": "Hatchery: supply sterile/ all-female triploid seed, keep records of stocks, biosecurity, no release of surplus fish", "marks": 2}, {"point": "Farmers: farms sited away from flood zones with high dykes, screened outlets, careful harvesting/ transport, no dumping of fish", "marks": 2}, {"point": "Regulation and awareness: licensing, inspection, training, emergency plan and reporting of escapes", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Fishery Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-fish2012-case2', 5, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The FAO Code of Conduct for Responsible Fisheries, a voluntary guide for sustainable fisheries and aquaculture, was adopted in:', null, 'The Code was adopted by the FAO Conference in October 1995; it covers fisheries management, fishing operations, aquaculture, post-harvest practice and trade.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: FAO, Code of Conduct for Responsible Fisheries (1995) https://www.fao.org/3/v9878e/v9878e00.htm"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2015', false, 1), ('B', '2002', false, 2), ('C', '1995', true, 3), ('D', '1982', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In closed-system transport of fish seed in polythene bags, the bag is usually filled with:', null, 'Bags are filled about one-third with water and the rest with pure oxygen, then sealed; the large oxygen volume keeps fish alive for many hours.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'About one-third water and two-thirds oxygen', true, 1), ('B', 'Oxygen only, with the fish kept moist', false, 2), ('C', 'Water only, filled to the top', false, 3), ('D', 'About two-thirds water and one-third air', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'White, cotton-wool like growth on the skin of injured fish and on dead eggs in a hatchery is typical of infection by:', null, 'Saprolegnia is a water mould (oomycete) that grows as white or grey cottony tufts on wounds and on dead or unfertilised eggs.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lernaea', false, 1), ('B', 'Saprolegnia', true, 2), ('C', 'Aeromonas hydrophila', false, 3), ('D', 'Argulus', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most suitable water temperature range for good growth of rainbow trout is about:', null, 'Rainbow trout is a cold-water fish growing best at about 10-18 °C (optimum near 15 °C); above about 21 °C it is stressed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: FAO Cultured Aquatic Species Information Programme, Oncorhynchus mykiss https://www.fao.org/fishery/en/culturedspecies/oncorhynchus_mykiss"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10-18 °C', true, 1), ('B', '28-34 °C', false, 2), ('C', '0-4 °C', false, 3), ('D', '20-28 °C', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following carps is mainly a filter feeder on phytoplankton in a polyculture pond?', null, 'Silver carp feeds on phytoplankton in the surface waters; grass carp eats aquatic plants, common carp and mrigal feed on the bottom.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'fishery-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Fishery Science): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'fishery'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Grass carp', false, 1), ('B', 'Common carp', false, 2), ('C', 'Mrigal', false, 3), ('D', 'Silver carp', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
insert into public.question_appearances (question_id, year, note) select q.id, 2012, 'Also asked in BCSE 2012 Main Examination, Technical Paper III, Fishery Science (2012 MCQ 22)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2023' and strpos(q.stem, 'What is the scientific name of Golden Mahseer?') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2012, 'Also asked in BCSE 2012 Main Examination, Technical Paper III, Fishery Science (2012 Case 2 Question 2(b))' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2020' and strpos(q.stem, 'five essential management considerations you would make to ensure successful') > 0 on conflict do nothing;
insert into public.question_appearances (question_id, year, note) select q.id, 2012, 'Also asked in BCSE 2012 Main Examination, Technical Paper III, Fishery Science (2012 Case 2 Question 3)' from public.questions q where q.specialisation_id = (select id from public.specialisations where code = 'fishery') and q.ai_review->'source'->>'year' = '2023' and strpos(q.stem, 'List out the core functions of the following agencies in Bhutan') > 0 on conflict do nothing;
commit;

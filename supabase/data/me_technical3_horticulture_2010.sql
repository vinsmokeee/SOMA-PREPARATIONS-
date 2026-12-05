-- ME Paper III (Technical, Horticulture): BCSE 2010, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'horticulture', 'Horticulture' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'horticulture') is null then raise exception 'unknown specialisation horticulture'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Citrus cultivation in Bhutan is dominated by', null, 'Mandarin (Citrus reticulata Blanco) is by far the main citrus of Bhutan and a major cash and export crop.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Horticulture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Citrus limon', false, 1), ('B', 'Citrus aurantifolia', false, 2), ('C', 'Citrus sinensis', false, 3), ('D', 'Citrus reticulata Blanco', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The first symptom is a yellowish-green blotch near the base of the leaf between the midrib and the outer edge. The yellow area enlarges until the only green remaining is at the tip and base of the leaf, as an inverted V-shaped area on the midrib. This is the sign of', null, 'Magnesium deficiency gives interveinal yellowing of older leaves; in citrus a green inverted V remains at the leaf base along the midrib.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Horticulture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Potassium deficiency', false, 1), ('B', 'Phosphorus deficiency', false, 2), ('C', 'Magnesium deficiency', true, 3), ('D', 'Nitrogen deficiency', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Potato originated in the highlands of', null, 'The potato was domesticated in the Andes of South America (Peru-Bolivia).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Horticulture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Africa', false, 1), ('B', 'Asia', false, 2), ('C', 'Europe', false, 3), ('D', 'South America', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Wild edible mushrooms have been collected and eaten in Bhutan since time immemorial. The most popular wild edible mushroom with export market potential is', null, 'Matsutake (Tricholoma matsutake, ''Sangay shamu'') is collected in Bumthang, Genekha and other areas and exported to Japan at high prices.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Horticulture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cantharellus cibarius', false, 1), ('B', 'Auricularia auricula', false, 2), ('C', 'Lyophyllum shimeji', false, 3), ('D', 'Tricholoma matsutake', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'India is the second largest producer of vegetables, next only to', null, 'China is the world''s largest vegetable producer; India is second.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Horticulture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Australia', false, 1), ('B', 'China', true, 2), ('C', 'Mexico', false, 3), ('D', 'Canada', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Vegetables are richer in this mineral than fruit crops are. Most of the body''s requirement can be met from green leaves, and even nutritional anaemia can be easily cured by leafy vegetables. It is an essential part of the red blood corpuscle and of the best-known oxygen carrier in the body. What mineral is it?', null, 'Iron is part of haemoglobin, the oxygen carrier of red blood cells; green leafy vegetables are good sources and help prevent iron-deficiency anaemia.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Horticulture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Calcium', false, 1), ('B', 'Iron', true, 2), ('C', 'Phosphorus', false, 3), ('D', 'Sodium', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An endogenous growth substance present in plants that increases cell division and cell elongation, promotes the growth of leaves, flowers and fruits, and also breaks dormancy and induces flowering. What is it?', null, 'Gibberellins promote cell division and elongation (stem growth), break seed and bud dormancy, induce flowering in some plants and increase fruit size.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Horticulture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Auxins', false, 1), ('B', 'Abscisic acid', false, 2), ('C', 'Ethylene', false, 3), ('D', 'Gibberellins', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Radish, Raphanus sativus L., belongs to the family', null, 'Radish belongs to the Cruciferae (Brassicaceae, mustard family), with cabbage, cauliflower and turnip.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Horticulture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Solanaceae', false, 1), ('B', 'Alliaceae', false, 2), ('C', 'Cruciferae', true, 3), ('D', 'Chenopodiaceae', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Olericulture deals with the production, storage, processing and marketing of', null, 'Olericulture is the branch of horticulture dealing with vegetable crops; pomology covers fruits.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Horticulture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vegetables', true, 1), ('B', 'Nuts', false, 2), ('C', 'Medicinal plants', false, 3), ('D', 'Fruits', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which crop does not need a pollinizer variety?', null, 'Edible bananas are parthenocarpic (fruits develop without pollination and are seedless), so no pollinizer is needed; apple and kiwifruit need pollinizers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Horticulture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Banana', true, 1), ('B', 'Apple', false, 2), ('C', 'Kiwi fruit', false, 3), ('D', 'Mango', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Interspecific hybridisation refers to', null, 'Interspecific hybridisation is crossing two different species (usually of the same genus); crossing genera is intergeneric.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Horticulture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Crossing of three different sub-species', false, 1), ('B', 'Crossing of two different species of plants', true, 2), ('C', 'None of the above', false, 3), ('D', 'Crossing of two different genera of plants', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A popular method of processing vegetables and fruits which employs an energy form termed ionising radiation is called', null, 'Food irradiation exposes food to ionising radiation (gamma rays, electron beams, X-rays) to kill pests and micro-organisms and delay sprouting or ripening.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Horticulture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Food irradiation', true, 1), ('B', 'Freeze drying', false, 2), ('C', 'Microwaving', false, 3), ('D', 'Pasteurisation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Vitamins and minerals are required by our body for', null, 'Vitamins and minerals give no energy; they are needed for metabolic reactions (as coenzymes, cofactors), electrolyte balance, bones and blood.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Horticulture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Heat generation', false, 1), ('B', 'Muscle development', false, 2), ('C', 'Electrolyte balance and metabolic processes', true, 3), ('D', 'Providing energy', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Glycaemic index is a', null, 'The glycaemic index ranks carbohydrate foods by how much they raise blood glucose compared with glucose or white bread.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Horticulture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Measure of the effect of carbohydrate on blood haemoglobin level', false, 1), ('B', 'Measure of the effect of proteins on blood sugar level', false, 2), ('C', 'Measure of the effect of proteins on blood haemoglobin level', false, 3), ('D', 'Measure of the effect of carbohydrate on blood sugar level', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The WTO (World Trade Organization) was established on 1 January 1995 as a result of the Uruguay Round, and it replaced', null, 'The WTO (1995) replaced GATT (1947) as the body for international trade rules; GATS is one of the WTO agreements.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Horticulture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'SAFTA (South Asian Free Trade Area)', false, 1), ('B', 'GATT (General Agreement on Tariffs and Trade)', true, 2), ('C', 'SAPTA (SAARC Preferential Trading Arrangement)', false, 3), ('D', 'GATS (General Agreement on Trade in Services)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A type of farming that uses ICT-based, within-field management of crops with technologies such as GIS, GPS and remote sensing, increasing production efficiency, improving produce quality, using inputs efficiently and conserving energy, is called', null, 'Precision farming uses GPS, GIS, remote sensing and sensors to manage variation within fields and apply inputs exactly where needed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Horticulture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nature farming', false, 1), ('B', 'Organic farming', false, 2), ('C', 'Conventional farming', false, 3), ('D', 'Precision farming', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'One of the most important medicinal plants found in Bhutan in Lauri geog under Samdrup Jongkhar Dzongkhag is well known for its very bitter taste and its medicinal value. What is it?', null, 'Chirata (Swertia chirayita), an intensely bitter medicinal herb, grows wild and is now cultivated in Lauri gewog, Samdrup Jongkhar.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Horticulture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Saussurea lappa', false, 1), ('B', 'Carthamus tinctorius', false, 2), ('C', 'Swertia chirayita', true, 3), ('D', 'Carum carvi', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Flowers which are highly suitable for making dried flowers without much intervention are', null, 'Statice (Limonium) and strawflower (Xerochrysum/ Helichrysum) are ''everlasting'' flowers that dry naturally and keep their colour and shape.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Horticulture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tulips and daffodils', false, 1), ('B', 'Statice and strawflower', true, 2), ('C', 'Geraniums and begonias', false, 3), ('D', 'Roses and carnations', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A technique that transfers gene(s) of interest to develop and improve plants, animals and other organisms is called', null, 'Genetic engineering (recombinant DNA technology) transfers chosen genes into an organism, across species barriers if needed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Horticulture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Genetic engineering', true, 1), ('B', 'Conventional breeding', false, 2), ('C', 'Mutation', false, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'It is a micaceous mineral that expands markedly when heated. Chemically it is a hydrated magnesium-aluminium-iron silicate, neutral in reaction with good buffering properties, insoluble in water, and widely used as a medium for propagating and growing nursery plants. What is it?', null, 'Vermiculite is a micaceous mineral expanded by heating; it holds water and nutrients and has good buffering and cation exchange. Perlite is volcanic glass.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Horticulture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Vermiculite', true, 1), ('B', 'Peat', false, 2), ('C', 'Perlite', false, 3), ('D', 'Rockwool', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Soil reaction (or pH) is a measure of the concentration of', null, 'pH is the negative logarithm of the hydrogen ion concentration (activity) of the soil solution.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Horticulture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Haze particles in the soil', false, 1), ('B', 'Hydrogen ions in the soil', true, 2), ('C', 'Carbon ions in the soil', false, 3), ('D', 'Oxygen ions in the soil', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Many plant species have specific mechanisms that prevent self-pollination. A mechanism where pollen is shed at a different time from when the pistil is receptive is called', null, 'Dichogamy is the maturing of anthers and stigma at different times (protandry or protogyny), which favours cross-pollination.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Horticulture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dioecy', false, 1), ('B', 'Dichogamy', true, 2), ('C', 'Monoecy', false, 3), ('D', 'Gametophytic sterility', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A seed class which is the progeny of breeder''s seed and is so handled as to maintain the highest standard of genetic identity and purity is called', null, 'Foundation seed is produced from breeder''s seed and kept at the highest genetic purity; certified seed is produced from foundation seed for farmers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Horticulture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Foundation seed', true, 1), ('B', 'Registered seed', false, 2), ('C', 'Certified seed', false, 3), ('D', 'Breeder''s seed', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The many different types of treatment devised to prevent or limit pests, diseases and disorders can be classified in several ways, but the simplest general distinction is between non-chemical and chemical treatments. Describe three non-chemical treatments in detail.', 'Three non-chemical treatments:
1. Cultural control: changing the way the crop is grown so that pests and diseases are less able to build up. Examples: crop rotation (e.g. not growing potato or tomato after a solanaceous crop, which breaks the cycle of soil-borne diseases such as bacterial wilt and late blight inoculum); using healthy, certified seed and disease-free planting material (e.g. HLB-free citrus seedlings); sanitation - removing and destroying infected leaves, fruits and pruned branches (e.g. fallen apple leaves that carry scab); proper spacing, pruning and drainage to reduce humidity; adjusting sowing time to avoid the peak of a pest; and balanced fertilisation.
2. Biological control: using living natural enemies to keep pests below damaging levels. Predators (ladybird beetles and lacewings eat aphids), parasitoids (Trichogramma wasps lay eggs in moth eggs) and microbial agents (Bacillus thuringiensis against caterpillars, Trichoderma against soil-borne fungi, NPV viruses) are released or conserved by avoiding broad-spectrum pesticides and providing flowering plants for them.
3. Physical and mechanical control: directly removing, trapping or excluding pests. Examples: hand-picking of caterpillars and egg masses; pheromone traps (fruit fly traps in citrus), yellow sticky traps and light traps; nets and row covers; fruit bagging; mulches and barriers; and heat treatment such as hot-water treatment of seeds or soil solarisation with plastic sheets.
(Use of resistant varieties and legal measures such as plant quarantine are also accepted.)', null, '[{"point": "Any three non-chemical methods, each named and described with how it works and an example (about 1.67 marks each): cultural (crop rotation, resistant varieties, sanitation/ removal of infected material, timing of sowing, spacing, balanced nutrition, healthy seed/ planting material); physical/ mechanical (hand picking, traps - light, pheromone, sticky; barriers, nets, mulches, hot water/ solar treatment); biological (natural enemies - predators, parasitoids, pathogens such as Bt, Trichoderma); legal/ quarantine; host plant resistance", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Horticulture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The PCR (polymerase chain reaction) is a versatile technique that was invented in the mid-1980s. Since the introduction of thermostable DNA polymerases in 1988, the use of PCR in research and clinical laboratories has increased tremendously. Describe some of the uses of PCR in horticulture research.', 'PCR amplifies a selected segment of DNA many millions of times through repeated cycles of denaturation (about 94 C), annealing of specific primers (50-65 C) and extension by a heat-stable DNA polymerase such as Taq (72 C). Because it is fast, sensitive and specific, it has many uses in horticulture research:
1. Diagnosis of plant diseases: detecting pathogens - bacteria, viruses, viroids, phytoplasmas and fungi - even before symptoms appear and at very low levels. For example, Candidatus Liberibacter asiaticus (citrus greening/ HLB) is confirmed by PCR in citrus leaves and in psyllid vectors; viruses of potato, apple and cardamom are detected by RT-PCR.
2. Indexing and certification of planting material: mother plants, budwood and nursery seedlings are tested so that only disease-free material is propagated (clean citrus and apple nurseries).
3. DNA fingerprinting and variety identification: PCR-based markers (SSR/ microsatellites, RAPD, ISSR, SNPs) identify cultivars and rootstocks, check the true-to-type nature and purity of seed and planting material, and protect breeders'' rights.
4. Genetic diversity and germplasm studies: characterising landraces and wild relatives (e.g. Bhutanese chilli, citrus, mandarin and apple collections) for conservation and use in breeding.
5. Plant breeding: marker-assisted selection for genes of disease resistance or quality, mapping genes and QTLs, confirming hybrids, identifying the sex of seedlings in dioecious crops (e.g. kiwifruit, papaya) early, and checking transgenic plants.
6. Gene expression and molecular studies: RT-PCR and real-time (quantitative) PCR measure the activity of genes involved in ripening, flowering, stress tolerance and so on.', null, '[{"point": "Brief principle: PCR makes millions of copies of a chosen DNA segment by repeated cycles of denaturation, primer annealing and extension with a heat-stable (Taq) polymerase", "marks": 1}, {"point": "Uses (at least four, about 1 mark each): detection/ diagnosis of plant pathogens, including latent infection and indexing of planting material (e.g. HLB bacterium in citrus, viruses, phytoplasmas) and certification of disease-free nurseries; DNA fingerprinting/ variety identification and purity testing (SSR, RAPD, ISSR markers); genetic diversity studies and germplasm characterisation (landraces); marker-assisted selection and gene mapping in breeding; checking hybrids, transgenics and sex of seedlings; gene cloning and expression (RT-PCR)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Horticulture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Apart from providing nutrition, a few vegetables are also sources of antioxidants and are used to help cure some commonly occurring diseases in humans. List three such vegetables and describe their curing (health-protecting) properties.', 'Three vegetables with antioxidant and health-protecting properties:
1. Tomato: rich in lycopene (the red carotenoid), vitamin C and beta-carotene. Lycopene is a strong antioxidant that neutralises free radicals; diets rich in tomato products are linked with lower risk of prostate and some other cancers and of heart disease (cooking with a little oil increases lycopene absorption).
2. Garlic (and onion): contain sulphur compounds such as allicin (formed when garlic is crushed) and flavonoids such as quercetin (onion). They have antibacterial and antifungal action, help lower blood pressure and blood cholesterol and reduce platelet clumping, and so help protect against heart disease; they have long been used in traditional medicine for colds and infections.
3. Carrot: very rich in beta-carotene, which the body changes into vitamin A. It prevents vitamin A deficiency and night blindness, supports healthy eyes, skin and the immune system, and acts as an antioxidant.
(Other accepted examples: broccoli and cabbage - sulforaphane and vitamin C, with anti-cancer and immune effects; spinach and other leafy greens - lutein and zeaxanthin for the eyes, folate and iron against anaemia; bitter gourd - lowers blood sugar in diabetes; chilli - vitamin C and capsaicin; ginger and turmeric - anti-inflammatory gingerols and curcumin.)
Note: these vegetables support health and help prevent and manage disease as part of a balanced diet; they do not replace medical treatment.', null, '[{"point": "Three suitable vegetables named, each with its antioxidant/ active compound and health property (about 1.67 marks each), e.g. tomato - lycopene: antioxidant, lower risk of prostate cancer and heart disease; carrot - beta-carotene (provitamin A): night blindness, eye and skin health, immunity; garlic/ onion - allicin, quercetin and sulphur compounds: lower blood pressure and cholesterol, antimicrobial; broccoli/ cabbage - sulforaphane, vitamin C: anti-cancer, immunity; spinach and leafy greens - lutein, folate, iron: eye health, anaemia; bitter gourd - charantin: lowers blood sugar; chilli - capsaicin and vitamin C: pain relief, metabolism; ginger, turmeric - gingerols, curcumin: anti-inflammatory, digestion", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Horticulture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
The growth and development of vegetable crops are influenced both by internal factors of the crop and by external factors prevailing around the crop. Describe all the dominating factors influencing the crops, and the major interventions that can be made to improve the growth and development of vegetable crops in Bhutan.

1. Describe the internal (genetic and physiological) factors that influence the growth and development of vegetable crops. (15 marks)', 'Internal factors are those within the plant itself:
1. Genetic factors: the species and variety decide the potential yield, earliness or lateness, plant habit, quality (colour, taste, keeping quality), adaptation to altitude and climate, tolerance of heat, cold or drought, and resistance to pests and diseases. For example, some cabbage and onion varieties need vernalisation (cold) and a particular day length to bolt or bulb; F1 hybrids give higher yields and uniformity than many open-pollinated varieties.
2. Hormonal and physiological factors: plant hormones regulate growth and development - auxins (cell elongation, rooting, fruit set), gibberellins (stem elongation, bolting, breaking dormancy), cytokinins (cell division), ethylene (ripening, senescence, sex expression in cucurbits) and abscisic acid (dormancy, stomatal closure). Photosynthetic efficiency, respiration and the partitioning of assimilates between leaves, roots and fruits or tubers (source-sink relationship) decide how much yield is formed.
3. Seed and plant condition: seed quality and vigour, the age and hardiness of seedlings at transplanting, juvenility (a plant must reach a certain size before flowering), the carbon:nitrogen balance and the size and health of the root system all influence growth.', null, '[{"point": "Genetic factors: species and variety (yield potential, earliness, adaptation, resistance to pests/ diseases and stresses, photoperiod and vernalisation needs, quality); hybrids vs open-pollinated", "marks": 6}, {"point": "Physiological/ hormonal factors: plant hormones (auxins, gibberellins, cytokinins, ethylene, ABA) controlling growth, flowering, fruit set, dormancy, ripening; source-sink balance, photosynthetic efficiency, assimilate partitioning", "marks": 5}, {"point": "Seed and plant factors: seed quality and vigour, age of seedlings at transplanting, juvenility/ phase change, carbon:nitrogen ratio, root system", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Horticulture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-hort2010-case1', 1, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
The growth and development of vegetable crops are influenced both by internal factors of the crop and by external factors prevailing around the crop. Describe all the dominating factors influencing the crops, and the major interventions that can be made to improve the growth and development of vegetable crops in Bhutan.

2. Describe the external (environmental) factors that influence the growth and development of vegetable crops. (15 marks)', 'External factors are those of the environment around the crop:
1. Climatic factors:
- Temperature: each vegetable has an optimum range. Cool-season crops (cabbage, cauliflower, broccoli, potato, radish, peas, leafy greens) grow best at about 15-20 C; warm-season crops (chilli, tomato, beans, cucurbits) need about 20-30 C and are killed by frost. Extremes cause bolting, poor fruit set or flower drop.
- Light: intensity affects photosynthesis; photoperiod controls bulbing in onion and flowering in some crops.
- Water: rainfall, irrigation and humidity - drought reduces growth, too much rain causes waterlogging and disease; high humidity favours blights.
- Wind, hail and frost cause physical damage. In Bhutan, altitude (from about 200 m in the south to over 3000 m in the north) creates very different climates within short distances.
2. Edaphic (soil) factors: soil texture and structure, depth, drainage, pH (most vegetables prefer pH 6-7), organic matter, and supply of nutrients (nitrogen, phosphorus, potassium, calcium, boron and other micronutrients) and water.
3. Biotic factors: insect pests (aphids, cutworms, fruit borers), diseases (blights, wilts, viruses), weeds competing for water and nutrients, damage by wild animals (wild pigs, deer, monkeys) and the presence of pollinators.
4. Management: sowing time, spacing, nutrient and water management, mulching and protection practised by the farmer.', null, '[{"point": "Climatic: temperature (optimum ranges, cool- vs warm-season crops, frost, heat), light (intensity, photoperiod - bulbing in onion, flowering), rainfall/ humidity, wind, hail; altitude in Bhutan", "marks": 6}, {"point": "Edaphic (soil): texture, structure, drainage, pH, organic matter, nutrients (N, P, K, micronutrients), soil moisture and water supply", "marks": 5}, {"point": "Biotic and management: pests, diseases, weeds, wildlife, pollinators; cultural practices (spacing, irrigation, fertiliser, mulching, protected cultivation)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Horticulture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-hort2010-case1', 2, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
The growth and development of vegetable crops are influenced both by internal factors of the crop and by external factors prevailing around the crop. Describe all the dominating factors influencing the crops, and the major interventions that can be made to improve the growth and development of vegetable crops in Bhutan.

3. What major interventions can be made to improve the growth and development of vegetable crops in Bhutan? (20 marks)', 'Major interventions to improve vegetable growth and production in Bhutan:
1. Better varieties and seed: test and release improved, high-yielding varieties and hybrids adapted to each agro-ecological zone (low, mid and high altitude), with resistance to major diseases (e.g. chilli wilt and blight, late blight of potato); ensure a reliable supply of quality seed and healthy seedlings through the national seed centre and community seed production; conserve and improve good local landraces such as Bhutanese chillies.
2. Soil fertility and nutrient management: soil testing; use of farmyard manure, compost and green manures to improve organic matter; balanced use of fertilisers where allowed; liming of acid soils; crop rotation with legumes.
3. Water management: irrigation channels, water harvesting ponds and tanks, drip and sprinkler irrigation and mulching to grow vegetables in the dry winter and spring; drainage in the monsoon.
4. Protected cultivation and season extension: greenhouses and polyhouses, low tunnels, raised nursery beds and plastic mulch allow early raising of seedlings, off-season production and cultivation at high altitude, reducing imports in winter.
5. Plant protection: integrated pest management - resistant varieties, crop rotation, field sanitation, biological control, pheromone and sticky traps, and safe, judicious use of pesticides; protection of crops from wild animals by electric fencing and community guarding.
6. Good agronomic practices: correct sowing time, spacing, thinning, staking and weeding; farm mechanisation (power tillers, small machines) to overcome labour shortage.
7. Institutional support and marketing: research and extension services and farmer training; commercial vegetable pockets and cooperatives; credit and inputs; farm roads; collection centres, cold stores and better post-harvest handling to reduce losses; assured markets (schools, institutions, buy-back schemes) so that farmers can sell their produce, supporting the national goal of vegetable self-sufficiency.', null, '[{"point": "Varieties and seed: improved, high-yielding, adapted and resistant varieties (including hybrids) for each agro-ecological zone; quality seed and seedling supply; conserve and improve landraces", "marks": 4}, {"point": "Soil and nutrient management: soil testing, organic manure/ compost, balanced fertilisers, liming of acid soils, green manures; water management - irrigation, drip/ sprinkler, water harvesting, drainage", "marks": 4}, {"point": "Protected cultivation and season extension: greenhouses/ poly-tunnels, nurseries, mulching, low tunnels to produce off-season vegetables and in cold areas; zoning/ commercial pockets", "marks": 4}, {"point": "Plant protection: IPM, resistant varieties, crop rotation, biological control, safe use of pesticides; protection from wildlife (electric fencing)", "marks": 4}, {"point": "Support services: research and extension, farmer training, farm mechanisation (power tillers), credit, cooperatives, roads/ markets, post-harvest handling and storage, cold chains, price support/ buy-back, self-sufficiency targets", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Horticulture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-hort2010-case1', 3, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Plant breeding aims to improve the characteristics of plants so that they become more desirable agronomically and economically. Chilli pepper is the most important vegetable in the Bhutanese diet, and many local chilli landraces are grown in different parts of the country.

1. Describe the main objectives of plant breeding. (20 marks)', 'The main objectives of plant breeding are:
1. Higher yield: developing varieties (including F1 hybrids) that give more produce per unit area through better plant architecture, more fruits or larger fruits, and more efficient use of light, water and nutrients; and stable yields from year to year.
2. Improved quality: better nutritional value (vitamins, minerals, protein), taste, flavour, colour, size and shape, pungency (in chilli), keeping quality and shelf life, and suitability for processing and for consumer and market preferences.
3. Resistance to biotic stresses: resistance or tolerance to diseases (fungal, bacterial and viral), insect pests and nematodes, which reduces crop losses and the need for pesticides.
4. Tolerance of abiotic stresses: tolerance of drought, cold and frost, heat, waterlogging, soil acidity or salinity, and adaptation to different altitudes and to climate change.
5. Change in maturity: early or late varieties that fit into cropping systems, escape stresses or extend the harvest season.
6. Desirable plant type and adaptation: compact, uniform plants suited to dense planting, protected cultivation or mechanical harvesting; varieties insensitive to day length or temperature for wider adaptation.
7. Removal of undesirable features, such as toxic or anti-nutritional substances, excessive bitterness, shattering or seed dormancy where it is not wanted.', null, '[{"point": "Higher yield and yield stability", "marks": 4}, {"point": "Better quality: nutritional value, taste, colour, size, pungency, shelf life, processing quality, market preferences", "marks": 4}, {"point": "Resistance/ tolerance to biotic stresses - diseases, insect pests, nematodes", "marks": 4}, {"point": "Tolerance to abiotic stresses - drought, cold, heat, frost, waterlogging, acid soils; wider adaptation to environments and climate change", "marks": 4}, {"point": "Other: earliness/ maturity to fit cropping systems, plant type suitable for mechanisation and dense planting, photoperiod/ temperature insensitivity, removal of undesirable traits (toxins, bitterness), uniformity (hybrids)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Horticulture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-hort2010-case2', 1, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Plant breeding aims to improve the characteristics of plants so that they become more desirable agronomically and economically. Chilli pepper is the most important vegetable in the Bhutanese diet, and many local chilli landraces are grown in different parts of the country.

2. Why should we employ plant breeding techniques to improve our local chilli pepper landraces in Bhutan? (15 marks)', 'Reasons to improve local chilli landraces by plant breeding:
1. Importance of chilli: chilli is eaten daily as a vegetable (ema datshi) and not just a spice; demand is very high and in the off-season large quantities are imported, so higher domestic production is needed for food self-sufficiency, food safety and farm income.
2. Value of landraces: local landraces from different regions have the taste, pungency, aroma, fruit shape and colour that Bhutanese consumers prefer and are adapted to local climates and soils. They represent valuable genetic diversity that has been selected by farmers for generations and must not be lost.
3. Weaknesses of landraces: yields are generally low and variable; seed is often mixed and impure because chilli cross-pollinates partly; many landraces are susceptible to diseases such as Phytophthora blight and wilt, anthracnose and viruses, and to pests; and fruiting may be short or late. Farmers are replacing them with imported hybrids, so local diversity is being lost.
4. Benefits of breeding: improving the landraces combines their good qualities (taste, adaptation) with higher yield, disease and pest resistance, uniformity and better shelf life. This raises production and income, reduces imports and pesticide use, conserves and adds value to Bhutan''s own genetic resources, and allows registered Bhutanese varieties with reliable seed supply.', null, '[{"point": "Importance of chilli: staple vegetable (ema datshi), high demand, large imports in the off-season; income for farmers", "marks": 3}, {"point": "Value of landraces: adapted to local conditions, preferred taste/ pungency and fruit types (e.g. Sha ema, Bumthang/ Haa landraces, Dalle khorsani), genetic diversity - a resource that must be conserved", "marks": 4}, {"point": "Problems: low and variable yields, mixed/ impure seed, susceptibility to diseases (Phytophthora blight/ wilt, anthracnose, viruses) and pests, short season, loss of landraces to imported hybrids, climate change", "marks": 4}, {"point": "Benefits of breeding: higher yield, resistance, uniformity, quality kept, self-sufficiency, less import, farmers'' income, conservation of local diversity, registered Bhutanese varieties", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Horticulture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-hort2010-case2', 2, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Plant breeding aims to improve the characteristics of plants so that they become more desirable agronomically and economically. Chilli pepper is the most important vegetable in the Bhutanese diet, and many local chilli landraces are grown in different parts of the country.

3. How should we employ plant breeding techniques to improve our local chilli pepper landraces in Bhutan? (15 marks)', 'Steps to improve local chilli landraces:
1. Collect and conserve: collect seed of local landraces from all regions; store it in the National Biodiversity Centre gene bank and maintain field collections.
2. Characterise and evaluate: describe each landrace for plant and fruit traits (shape, size, colour, pungency), yield, earliness and quality, and screen it for resistance to major diseases and pests and for tolerance of cold or heat; molecular markers can measure diversity and identify duplicates.
3. Selection: because landraces are mixtures, pure-line or mass selection of the best plants, with selfing under bags or isolation to prevent crossing, gives improved, uniform varieties quickly. Participatory varietal selection lets farmers choose the plants with the taste and type they want.
4. Hybridisation and backcrossing: cross selected landraces with lines carrying high yield or disease resistance (for example resistance to Phytophthora or viruses), then select in segregating generations (pedigree method) or backcross to the landrace to transfer the resistance while keeping its local quality. F1 hybrids between good local lines can give higher yields; male sterility can be used to make hybrid seed cheaply. Marker-assisted selection speeds up the transfer of resistance genes.
5. Testing and release: test promising lines in multi-location and on-farm trials in different agro-ecological zones, then release and register the best as varieties.
6. Seed production and maintenance: produce breeder, foundation and certified seed with isolation; train farmer seed-producer groups so that pure seed of the improved varieties reaches farmers.', null, '[{"point": "Collection, conservation and characterisation of landraces (germplasm collection, gene bank, morphological and molecular characterisation, evaluation for yield, quality, resistance)", "marks": 4}, {"point": "Selection methods: pure-line/ mass selection within landraces and pedigree selection, with isolation/ bagging to control cross-pollination; participatory varietal selection with farmers in different locations", "marks": 4}, {"point": "Hybridisation: crossing good landraces with resistant/ high-yielding lines, backcrossing to add resistance genes; F1 hybrid development; use of male sterility; marker-assisted selection", "marks": 4}, {"point": "Testing, release and seed system: multi-location trials, release and registration of varieties, breeder/ foundation/ certified seed production, farmer seed groups", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Horticulture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-hort2010-case2', 3, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Anthracnose of chilli, which causes sunken, dark spots with rings of spores on ripening fruits, is caused by the fungus', null, 'Chilli anthracnose (fruit rot, die-back) is caused by Colletotrichum species; P. infestans causes late blight of potato, Venturia apple scab and Erwinia (Pectobacterium) a bacterial soft rot.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Colletotrichum spp. (e.g. C. capsici)', true, 1), ('B', 'Erwinia carotovora', false, 2), ('C', 'Venturia inaequalis', false, 3), ('D', 'Phytophthora infestans', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Large cardamom, an important cash crop of Bhutan, is botanically', null, 'Large (black) cardamom is Amomum subulatum (Zingiberaceae); Elettaria cardamomum is small (green) cardamom, Zingiber ginger and Curcuma turmeric.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Curcuma longa', false, 1), ('B', 'Elettaria cardamomum', false, 2), ('C', 'Amomum subulatum', true, 3), ('D', 'Zingiber officinale', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bt crops such as Bt cotton and Bt maize are genetically modified to', null, 'Bt crops carry cry genes from Bacillus thuringiensis that make proteins toxic to certain insect larvae (bollworms, stem borers); herbicide tolerance is a different GM trait.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'horticulture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Horticulture): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'horticulture'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Delay fruit ripening', false, 1), ('B', 'Fix atmospheric nitrogen', false, 2), ('C', 'Produce an insecticidal protein from the bacterium Bacillus thuringiensis', true, 3), ('D', 'Tolerate the herbicide glyphosate', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
commit;

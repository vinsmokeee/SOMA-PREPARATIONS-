-- ME Paper III (Technical, Animal Science): BCSE 2013, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'animal-science', 'Animal Science' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'animal-science') is null then raise exception 'unknown specialisation animal-science'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hormone responsible for the growth of mammary tissue, and stimulates milk production in postpartum mammals.', null, 'Prolactin (from the anterior pituitary) promotes growth of mammary secretory tissue and starts and maintains milk secretion after birth; oxytocin causes milk let-down.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Progesterone', false, 1), ('B', 'Prolactin', true, 2), ('C', 'Oxytocin', false, 3), ('D', 'Estrogen', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The standard pasture seed mixture for the temperate regions of Bhutan consists of:', null, 'The standard temperate mixture is Italian ryegrass, tall fescue and cocksfoot (orchard grass) with white clover; Ruzi and Desmodium are subtropical.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Italian rye, Tall fescue and Ruzi', false, 1), ('B', 'Italian rye, Tall fescue and Lucern', false, 2), ('C', 'Italian rye, Tall fescue, Cocks foot and White clover', true, 3), ('D', 'Italian rye, Cocks foot and Green leaf desmodium', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The first outbreak of Avian Influenza (H5N1) in Bhutan occurred in the year:', null, 'Bhutan''s first H5N1 outbreak was in backyard chickens at Rinchending, Chhukha, in February 2010.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2010', true, 1), ('B', '2006', false, 2), ('C', '2008', false, 3), ('D', '2005', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The 37th Session of APHCA was recently held in Thimphu. What is the full form of APHCA?', null, 'APHCA is the FAO Animal Production and Health Commission for Asia and the Pacific.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Asia Pacific Health Commission for Animal', false, 1), ('B', 'Asia Pacific Humane Commission for Animal', false, 2), ('C', 'Animal Production and Health Commission for Asia and the Pacific', true, 3), ('D', 'Animal Production and Health Centre for Asia', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The popular winter fodder adopted by the dairy farmers in Bhutan is:', null, 'Oats are the main winter fodder grown by Bhutanese dairy farmers, fed green or conserved as hay/ silage.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Buckwheat', false, 1), ('B', 'Wheat', false, 2), ('C', 'Oat', true, 3), ('D', 'Barley', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An important development strategy adopted by the Department of Livestock for promotion of livestock enterprise in Bhutan is:', null, 'The Department of Livestock promotes livestock enterprises through farmers'' groups and cooperatives (e.g. milk producers'' groups) for production and marketing.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Formation of farmers groups and co-operatives', true, 1), ('B', 'Leasing of government land', false, 2), ('C', 'Foreign Direct Investment', false, 3), ('D', 'Contract farming', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'As per Livestock Statistics 2010, which of the following Dzongkhags do not have yaks:', null, 'Dagana is a southern, subtropical Dzongkhag with no yak herds; Trongsa, Wangdue and Lhuentse have alpine yak herding areas.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Trongsa', false, 1), ('B', 'Wangdue', false, 2), ('C', 'Lhuentse', false, 3), ('D', 'Dagana', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not a notifiable disease in Bhutan?', null, 'Anthrax, FMD and rabies are notifiable diseases; canine distemper is not notifiable.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Canine Distemper', true, 1), ('B', 'Anthrax', false, 2), ('C', 'Rabies', false, 3), ('D', 'Foot & Mouth Disease', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A disease of goat introduced in Bhutan in 2010 through Tsethar practice is:', null, 'PPR, a viral disease of goats and sheep, came with goats brought in from outside for release (tshethar); the other options were not the disease reported.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Goat pox', false, 1), ('B', 'Contagious Caprine Pleuropneumonia (CCPP)', false, 2), ('C', 'PPR (Peste des petits ruminants)', true, 3), ('D', 'Blue tongue', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The procedure used for stray dog population management and rabies control project funded jointly by RGOB and HSI (Humane Society International) in Bhutan is:', null, 'The HSI-RGoB programme used Catch, Neuter, Vaccinate and Release (CNVR) of stray dogs.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Catch, Neuter, vaccinate and Release', true, 1), ('B', 'Impounding of dogs', false, 2), ('C', 'Shooting of dogs', false, 3), ('D', 'Oral poisoning of dogs', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The body weight of a horse is 300 kg and the dose of Fenbendazole is 5 mg per Kg body weight. Fenbendazole is available as 25% w/w powder. How much Fenbedazole powder would you give to above horse?', null, 'Dose = 300 kg x 5 mg = 1500 mg = 1.5 g fenbendazole; the powder is 25%, so 1.5 / 0.25 = 6 g of powder.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '7.5 gm', false, 1), ('B', '6 gm', true, 2), ('C', '4.5 gm', false, 3), ('D', '1.5 gm', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If a cow is “anoestrus”, what does this mean?', null, 'Anoestrus means the cow is not cycling (no heat), e.g. from poor nutrition or after calving.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'She cycles only once a year', false, 1), ('B', 'She cycles every 21 days', false, 2), ('C', 'She cycles during specific season', false, 3), ('D', 'She is not cycling at all', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The primary vaccination for FMD in calves is:', null, 'Calves are first vaccinated against FMD at about 4 months, after maternal antibodies decline, with a booster about a month later and then every six months.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Between 1-3 months of age', false, 1), ('B', 'Between 4-5 months of age', true, 2), ('C', 'Between 6-12 months of age', false, 3), ('D', 'Above one year of age', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The main ingredient for energy in the cattle and poultry feed is:', null, 'Maize is the main energy source in cattle and poultry concentrate feed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Buckwheat', false, 1), ('B', 'Paddy', false, 2), ('C', 'Barley', false, 3), ('D', 'Maize', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Average lactation length of a jersey cow is:', null, 'Lactation is recorded on the standard 305-day basis, the expected lactation length of a dairy cow such as the Jersey.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '305 days', true, 1), ('B', '300 days', false, 2), ('C', '365 days', false, 3), ('D', '285 days', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following fish species is not reared in the National Centre for Aquaculture, Gelephug:', null, 'Gelephu is a warm-water centre for carps (common, grass, silver); brown trout is a cold-water fish.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Silver Carp', false, 1), ('B', 'Grass Carp', false, 2), ('C', 'Common Carp', false, 3), ('D', 'Brown trout', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The average time a bovine female in standing heat is:', null, 'Standing heat in cattle lasts on average about 12-18 hours.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2-3 days', false, 1), ('B', '12-18 hours', true, 2), ('C', '21 days', false, 3), ('D', '2-6 hours', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'One of the policies of the Department of Livestock is to promote cross breeding in cattle. On the other hand, the government also has emphasis on conservation of indigenous breeds of animals in the country. In relation to the above statement, answer the following questions.

a) Do you support this cross breeding policy and why? (2.4 marks)', 'a) Yes, I support the policy, with conditions. Crossing local cattle with exotic dairy breeds such as Jersey and Brown Swiss raises milk yield several times within one generation, increases farm income and helps Bhutan substitute imported dairy products; crossbreds also suit commercial and peri-urban farms with good feed. However it should be done according to breeding zones and the farmer''s feed resources, so that it does not wipe out local breeds that are hardy, disease-resistant and suited to steep land and low-input systems.', null, '[{"point": "A clear position with reasons: yes, crossbreeding with Jersey/ Brown Swiss raises milk yield quickly, earns income, substitutes imports and suits intensive farms; but it should be zoned and controlled so that it does not replace local breeds everywhere (local breeds are hardy, disease-resistant, fit for steep land and low inputs)", "marks": 2.4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.4,
    259, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2013-s1', 1, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.4, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'One of the policies of the Department of Livestock is to promote cross breeding in cattle. On the other hand, the government also has emphasis on conservation of indigenous breeds of animals in the country. In relation to the above statement, answer the following questions.

b) What would be the consequence of not having a breeding policy in the country? (1.2 marks)', 'b) Without a breeding policy, breeding would be haphazard: random crosses and inbreeding, genetic dilution and loss of indigenous breeds, animals unsuited to their environment, low productivity, and no direction for AI services, bull supply and investment.', null, '[{"point": "Indiscriminate breeding: genetic dilution and loss of indigenous breeds, inbreeding, unplanned and unsuitable crosses, poor production, waste of resources/ no direction for AI and bull supply", "marks": 1.2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.2,
    129, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2013-s1', 2, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 0.7, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'One of the policies of the Department of Livestock is to promote cross breeding in cattle. On the other hand, the government also has emphasis on conservation of indigenous breeds of animals in the country. In relation to the above statement, answer the following questions.

c) In your opinion, what are the possible ways to conserve indigenous livestock breeds? (2.4 marks)', 'c) Ways to conserve indigenous breeds: (1) in-situ conservation - declare conservation zones or areas where only local breeds (Nublang, Thrabum, Mithun, yak, local pigs and chickens) are bred and keep nucleus herds on government farms; (2) ex-situ conservation - store semen and embryos in a gene bank (cryopreservation); (3) incentives and support for farmers who keep local breeds, and recognise their value through niche, organic or branded products; (4) characterise, register and record the breeds, and raise awareness of their value.', null, '[{"point": "Any four, 0.6 each: in-situ conservation - breeding zones/ areas where crossbreeding is not done (e.g. Nublang, Mithun, yak, local pigs and poultry), nucleus/ conservation farms; incentives to farmers keeping local breeds; ex-situ - semen and embryo banks (cryopreservation), gene bank; characterisation, registration and recording; value addition/ niche products from local breeds; awareness and policy", "marks": 2.4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.4,
    259, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2013-s1', 3, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.4, 1 from me_q where key = 'S1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A farmer in Gelephu is interested in setting up a dairy farm of 15 Jersey cows. The farmer has no previous knowledge of dairy farming. He has adequate land, and the budget to set up the farm infrastructure, buy animals and basic dairy equipment. He approaches you for advice on the following issues.

a) Housing: What type of housing would you recommend to this farmer and why? (2.4 marks)', 'a) Gelephu is hot and humid, so I would recommend a well-ventilated, tail-to-tail (or head-to-head) stall barn: a raised site, high roof with good overhang and open or half-walled sides for air movement, a concrete floor sloping to a drain, feeding troughs and constant clean water, separate calf pens, a sick/ isolation pen and a covered manure pit or biogas plant. It reduces heat stress, keeps animals and udders clean (less mastitis), makes feeding, milking and cleaning easy and allows manure to be collected.', null, '[{"point": "Loose or tail-to-tail/ head-to-head stall barn suited to a hot, humid climate: raised, well-ventilated shed with high roof (open sides/ half walls), concrete sloping floor with drainage, feeding and water troughs, separate calf pens and sick pen, manure pit; reasons: heat stress, hygiene, mastitis prevention, easy feeding/ cleaning", "marks": 2.4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.4,
    259, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Pasture area per cow and the vaccination schedule are general guidance: a livestock officer should check them against current Bhutan recommendations."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2013-s2', 1, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.4, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A farmer in Gelephu is interested in setting up a dairy farm of 15 Jersey cows. The farmer has no previous knowledge of dairy farming. He has adequate land, and the budget to set up the farm infrastructure, buy animals and basic dairy equipment. He approaches you for advice on the following issues.

b) Feeding: How much land should he allocate to pasture development? (1.2 marks)', 'b) A Jersey cow needs about 40 kg of green fodder a day: 15 cows x 40 kg = 600 kg a day, or about 220 tonnes a year. Improved subtropical grasses such as Napier/ hybrid Napier, Guinea and Congo signal with legumes yield about 100-150 tonnes per hectare a year, so about 1.5-2 ha (4-5 acres) of well-managed fodder is needed; with grazing paddocks and a dry-season margin I would allocate about 5-8 acres (roughly 0.3-0.5 acre per cow).', null, '[{"point": "A reasoned estimate: about 40 kg green fodder per cow a day = 600 kg/day = about 220 t/year; improved grasses (Napier, Guinea, Congo signal) give about 100-150 t/ha/year, so about 1.5-2 ha (4-5 acres) of intensive fodder, i.e. about 5-8 acres with grazing and a dry-season margin (about 0.3-0.5 acre per cow)", "marks": 1.2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.2,
    129, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Pasture area per cow and the vaccination schedule are general guidance: a livestock officer should check them against current Bhutan recommendations."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2013-s2', 2, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 0.7, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A farmer in Gelephu is interested in setting up a dairy farm of 15 Jersey cows. The farmer has no previous knowledge of dairy farming. He has adequate land, and the budget to set up the farm infrastructure, buy animals and basic dairy equipment. He approaches you for advice on the following issues.

c) Health care: What vaccination and deworming schedule should the farmer follow for his dairy cows? (2.4 marks)', 'c) Vaccination (follow the Dzongkhag livestock sector''s schedule): foot-and-mouth disease every 6 months; haemorrhagic septicaemia and black quarter once a year before the monsoon; anthrax yearly in endemic areas; brucellosis as per national policy for heifers. Deworming: adult cows every 3-6 months (before and after the monsoon) against roundworms, and against liver flukes twice a year in the wet south; calves from 2-3 weeks of age and then monthly up to 6 months; ideally guided by faecal examination. Keep records and quarantine new animals.', null, '[{"point": "Vaccines: FMD every 6 months, HS and BQ yearly before the monsoon (and anthrax where endemic), brucellosis as per policy, following the Dzongkhag schedule; deworming: every 3-6 months/ before and after the monsoon, and for flukes (e.g. triclabendazole/ oxyclozanide) twice a year in wet areas; calves dewormed from 2-3 weeks and monthly to 6 months; based on faecal tests where possible", "marks": 2.4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.4,
    259, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Pasture area per cow and the vaccination schedule are general guidance: a livestock officer should check them against current Bhutan recommendations."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2013-s2', 3, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.4, 1 from me_q where key = 'S2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A case of chronic fasciolosis in a cow is presented to you. The cow is emaciated, weak and weighs about 200 kg. This has been confirmed by a laboratory through faecal examination, which showed 500 epg of Fasciola eggs. Answer the following questions.

a) What are the drugs available for treating this cow? (1.2 marks)', 'a) Drugs active against liver flukes: triclabendazole, oxyclozanide, albendazole (at the higher fluke dose, adult flukes only), closantel, nitroxynil, rafoxanide and clorsulon.', null, '[{"point": "Flukicides: triclabendazole, oxyclozanide, albendazole (adult flukes, higher dose), closantel, nitroxynil, clorsulon, rafoxanide", "marks": 1.2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.2,
    129, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Doses and the re-test interval should be checked against the drug label and Bhutan''s veterinary guidelines."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2013-s3', 1, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 0.7, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A case of chronic fasciolosis in a cow is presented to you. The cow is emaciated, weak and weighs about 200 kg. This has been confirmed by a laboratory through faecal examination, which showed 500 epg of Fasciola eggs. Answer the following questions.

b) What is the drug of choice to treat this animal? (2.4 marks)', 'b) Triclabendazole is the drug of choice because it kills both immature and adult flukes (chronic cases often have flukes of mixed ages), is given as a single oral dose and has a wide safety margin, which matters for a weak, emaciated cow. Supportive care (good feed, minerals, vitamins) should be given as well.', null, '[{"point": "Triclabendazole: kills immature and adult flukes, wide safety margin, single oral dose (also accept oxyclozanide for adult flukes with reasons); give supportive treatment for the weak cow", "marks": 2.4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.4,
    259, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Doses and the re-test interval should be checked against the drug label and Bhutan''s veterinary guidelines."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2013-s3', 2, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.4, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A case of chronic fasciolosis in a cow is presented to you. The cow is emaciated, weak and weighs about 200 kg. This has been confirmed by a laboratory through faecal examination, which showed 500 epg of Fasciola eggs. Answer the following questions.

c) What is the dose of the drug of choice that you recommend for this cow? (1.2 marks)', 'c) Triclabendazole at 12 mg per kg body weight orally: 12 mg x 200 kg = 2400 mg (2.4 g) as a single dose.', null, '[{"point": "Triclabendazole 12 mg/kg orally: 12 x 200 = 2400 mg (2.4 g) once", "marks": 1.2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.2,
    129, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Doses and the re-test interval should be checked against the drug label and Bhutan''s veterinary guidelines."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2013-s3', 3, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 0.7, 1 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A case of chronic fasciolosis in a cow is presented to you. The cow is emaciated, weak and weighs about 200 kg. This has been confirmed by a laboratory through faecal examination, which showed 500 epg of Fasciola eggs. Answer the following questions.

d) When should the farmer submit the faecal sample to the laboratory after your treatment? (1.2 marks)', 'd) The farmer should submit a faecal sample about 2-3 weeks (14-21 days) after treatment, so the egg count can be compared with the 500 epg before treatment to confirm that the treatment worked.', null, '[{"point": "About 2-3 weeks (14-21 days) after treatment, to check the faecal egg count reduction", "marks": 1.2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.2,
    129, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Doses and the re-test interval should be checked against the drug label and Bhutan''s veterinary guidelines."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2013-s3', 4, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S3d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S3d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 0.7, 1 from me_q where key = 'S3d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Bhutan has advocated Artificial Insemination (AI) in cattle for a long time. There are many advantages of AI, such as disease control, farmers need not maintain a breeding bull, and good quality semen is accessible to interested farmers. Answer the following questions.

a) In relation to the above statement, what are the major disadvantages of AI? (3 marks)', 'a) Disadvantages of AI: (1) it needs a trained technician and special equipment; (2) farmers must detect heat accurately and call the technician in time, which is difficult in scattered villages; (3) frozen semen needs a regular supply of liquid nitrogen and a cold chain, hard to maintain in remote areas; (4) poor technique, timing or semen handling lowers conception rates and causes repeat breeding; (5) poor hygiene or unscreened semen can spread disease; (6) wide use of a few bulls can spread genetic defects and narrow the genetic base.', null, '[{"point": "Any five, 0.6 each: needs trained technician and equipment; accurate heat detection by farmers, timing problems; liquid nitrogen/ cold chain and semen supply in remote areas; lower conception rates if done badly, repeat breeding; disease spread if hygiene or semen screening is poor; rapid spread of genetic defects/ narrowing of genetic base; costs; not feasible for scattered/ free-grazing herds", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2013-s4', 1, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Bhutan has advocated Artificial Insemination (AI) in cattle for a long time. There are many advantages of AI, such as disease control, farmers need not maintain a breeding bull, and good quality semen is accessible to interested farmers. Answer the following questions.

b) List the basic requirements to initiate AI in an established RNR centre. (3 marks)', 'b) Basic requirements: (1) a trained AI technician; (2) a liquid nitrogen container with a regular supply of liquid nitrogen; (3) frozen semen of the desired breeds; (4) AI kit - insemination gun, sheaths, gloves, thawing flask and thermometer, scissors, forceps, lubricant; (5) a crush or trevis to restrain cows; (6) breeding records and registers; (7) transport and phone contact with farmers; (8) farmers trained in heat detection, with veterinary support for pregnancy diagnosis and infertility cases.', null, '[{"point": "Any five, 0.6 each: trained AI technician; liquid nitrogen container and regular LN2 supply; frozen semen of desired breeds; AI gun, sheaths, gloves, thaw flask/ thermometer, lubricant, forceps, scissors; crush/ trevis for restraint; records and register (breeding cards); transport/ communication; farmers'' awareness and heat detection training; veterinary back-up for pregnancy diagnosis and infertility", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2013-s4', 2, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Cattle migration has been a traditional practice for livestock farmers in Bhutan since time immemorial. There are disadvantages as well as advantages in cattle migration. In relation to the above statement, answer the following questions.

a) Give your opinion as to why the farmers still practise cattle migration. (10 marks)', 'a) Farmers still migrate their cattle because: (1) there is not enough grazing and fodder near the village in some seasons, and fodder conservation and stall-feeding are not common; (2) high-altitude villages are snowbound and cold in winter, so herds move down to warmer valleys, while in the south summer heat, flies, leeches and disease push herds up to cooler pastures; (3) traditional grazing rights (tsamdro) at the winter and summer pastures have been held for generations; (4) fields at home are under crops in summer, so animals must be away; (5) it costs little - natural pasture is free and the farmer''s family has always done it; (6) lowland farmers welcome herds for their manure and often pay in grain or cash; (7) there are few alternative livelihoods for herders.', null, '[{"point": "Reasons (any five, 2 each): shortage of fodder and grazing near home in winter/ summer; cold and snow at high altitude in winter (to warm south) and heat, flies and disease in the south in summer; tradition and customary grazing rights (tsamdro) and social ties; crop fields occupied in the cropping season; large herds with no stall-feeding or fodder conservation; no alternative income/ low cost of migration; manure contracts with lowland farmers", "marks": 10}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Cattle migration practice and policy are described in general terms: a livestock officer should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2013-l1', 1, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'L1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'L1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'L1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Cattle migration has been a traditional practice for livestock farmers in Bhutan since time immemorial. There are disadvantages as well as advantages in cattle migration. In relation to the above statement, answer the following questions.

b) What are the benefits of cattle migration? (10 marks)', 'b) Benefits: (1) animals get fresh grazing all year at little or no cost; (2) better body condition, milk and calf production than if kept on poor home pastures; (3) home pastures rest and regrow; (4) dung is deposited on fields along the route, improving soil fertility, often bartered for food grain; (5) herders trade butter and cheese, and keep social and trade ties between highland and lowland communities; (6) crops at home are protected from the herd during the growing season; (7) remote rangelands are used productively, and hardy local breeds and the herding culture are maintained.', null, '[{"point": "Benefits (any five, 2 each): year-round fresh grazing at little cost; better body condition and production; rest and regrowth of home pastures; manure for crops along the route and at camps (exchanged for grain/ cash); trade and barter (butter, cheese) and social links; avoids crop damage at home in the cropping season; uses distant pasture resources; maintains traditional culture and hardy local breeds", "marks": 10}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Cattle migration practice and policy are described in general terms: a livestock officer should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2013-l1', 2, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'L1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'L1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'L1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Cattle migration has been a traditional practice for livestock farmers in Bhutan since time immemorial. There are disadvantages as well as advantages in cattle migration. In relation to the above statement, answer the following questions.

a) What are the benefits to the Department of Livestock if the cattle migration practice is stopped? (7 marks)', 'a) Benefits to the Department of Livestock: (1) disease control becomes easier - migrating herds spread FMD, HS, parasites and other diseases between Dzongkhags and across borders, and are hard to vaccinate or trace; (2) breed improvement and AI, extension, identification and census are easier when animals stay in one place; (3) the Department can plan intensive and semi-intensive dairying, fodder development and milk collection; (4) less damage to forests, pastures and crops along the routes and fewer conflicts with other farmers and forestry; (5) services can be delivered more efficiently at lower cost.', null, '[{"point": "Benefits to the Department: easier disease control (less spread of FMD, HS, parasites across Dzongkhags, easier vaccination and movement control, border diseases); easier delivery of AI and breed improvement, extension, census and identification; better planning, stall-feeding and intensive dairy; less forest/ pasture degradation and conflict with forestry/ farmers", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Cattle migration practice and policy are described in general terms: a livestock officer should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2013-l2', 1, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'L2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'L2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'L2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'L2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'L2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Cattle migration has been a traditional practice for livestock farmers in Bhutan since time immemorial. There are disadvantages as well as advantages in cattle migration. In relation to the above statement, answer the following questions.

b) Given the authority to you, what strategies would you adopt to discourage this practice? (7 marks)', 'b) Strategies: (1) develop improved pasture, winter fodder (oats), fodder trees and hay/ silage making near the villages so feed is available all year; (2) encourage fewer but more productive animals through crossbreeding and culling of unproductive stock; (3) support stall-feeding and semi-intensive systems with housing, water and credit; (4) organise milk collection, processing and markets so that settled dairying pays more than migration; (5) review grazing rights (tsamdro) and link them to sustainable use, with incentives for settled farming; (6) awareness, demonstrations and a gradual, consultative approach.', null, '[{"point": "Strategies: improved pasture and fodder (winter fodder, fodder trees, hay/ silage) near home; fewer but better animals - crossbreeding, culling unproductive stock; stall-feeding/ semi-intensive systems and housing support; milk collection and market access to make settled dairying pay; incentives, credit; tsamdro reform/ lease rules; awareness; phased approach and alternative livelihoods", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Cattle migration practice and policy are described in general terms: a livestock officer should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2013-l2', 2, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'L2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'L2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'L2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'L2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'L2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Cattle migration has been a traditional practice for livestock farmers in Bhutan since time immemorial. There are disadvantages as well as advantages in cattle migration. In relation to the above statement, answer the following questions.

c) What are the implications that you foresee for nomadic communities if you stopped cattle migration? (6 marks)', 'c) Implications for nomadic communities: (1) loss of a traditional livelihood and free grazing, with higher costs for fodder and housing, and the need to cut herd size; (2) loss of income from manure-for-grain exchange and trade along the routes; (3) social and cultural loss - customs, festivals and highland-lowland ties; (4) hardship for families with little land, and possible overgrazing near home if fodder is not developed; (5) resistance and conflict if done by force. These communities would need compensation, alternative livelihoods and support during the change.', null, '[{"point": "Implications: loss of livelihood and income for herders, loss of free grazing so higher feed costs, need to reduce herd size; social and cultural loss (traditions, highland-lowland ties, manure-for-grain exchange); hardship for families with no land or fodder; resistance/ conflict; possible over-grazing near home if not planned; need for compensation, alternatives and support", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Cattle migration practice and policy are described in general terms: a livestock officer should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2013-l2', 3, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'L2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'L2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'L2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'L2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'L2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'The poultry sector in Bhutan saw rapid progress over the years, partially fulfilling the eggs and meat requirement in the country. At the same time, as the demand for dairy products is increasing, the dairy sector in the country is not able to fulfil the dairy product requirement, resulting in imports of dairy products. As the trend in consumption of dairy products is increasing in the country, the future scope for the dairy industry stands bright. Answer the following questions.

a) What strategies would you recommend to increase the availability of dairy products in the country? (10 marks)', 'a) Strategies: (1) breed improvement - expand AI with Jersey and Brown Swiss semen, sexed semen to produce more heifers, and supply of quality crossbred heifers; (2) feed and fodder - improved pasture, winter fodder (oats), fodder trees, silage and hay making, and affordable concentrate feed made in the country; (3) animal health - vaccination, deworming and veterinary services close to farmers; (4) organise farmers into dairy groups and cooperatives; (5) milk collection centres with chilling units, processing plants and a cold chain to reach markets; (6) credit, subsidies and land lease for commercial and youth-led dairy farms and private investment; (7) value addition - butter, cheese, yoghurt, UHT and powdered milk to reduce imports; (8) research, training and extension on modern dairy management.', null, '[{"point": "Strategies: breed improvement (AI, crossbred Jersey/ Brown Swiss, sexed semen) ; feed and fodder (pasture, winter fodder, silage, affordable concentrate, TMR); animal health and services; organise farmers into dairy groups/ cooperatives; milk collection centres, chilling, processing plants, cold chain; credit and subsidies for commercial farms; value addition (cheese, butter, yoghurt, milk powder); youth/ private investment; research and extension", "marks": 10}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dairy programmes and figures are given in general terms: a livestock officer should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2013-l3', 1, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'L3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'L3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'L3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'L3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'L3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'The poultry sector in Bhutan saw rapid progress over the years, partially fulfilling the eggs and meat requirement in the country. At the same time, as the demand for dairy products is increasing, the dairy sector in the country is not able to fulfil the dairy product requirement, resulting in imports of dairy products. As the trend in consumption of dairy products is increasing in the country, the future scope for the dairy industry stands bright. Answer the following questions.

b) What challenges would you foresee in implementing the strategies? (10 marks)', 'b) Challenges: (1) steep terrain, small and scattered herds and poor roads make collection and services costly; (2) shortage and high cost of fodder and concentrate feed, much of it imported; (3) low AI coverage and conception rates, shortage of skilled staff; (4) disease outbreaks and the cost of health care; (5) labour shortage as youth migrate to towns, and limited capital; (6) competition from cheaper imported milk powder and dairy products; (7) weak cold chain, processing and marketing; (8) cultural reluctance to cull unproductive cattle, which then compete for feed; (9) climate change and wildlife predation.', null, '[{"point": "Challenges: steep terrain, small scattered herds, poor roads and collection costs; fodder and feed shortage, high cost of imported feed; low AI coverage, conception rates; diseases; limited capital, labour shortage and rural-urban migration; competition from cheap imported dairy products; weak cold chain and processing, market access; religious/ cultural constraints on culling unproductive animals; climate and human-wildlife conflict", "marks": 10}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dairy programmes and figures are given in general terms: a livestock officer should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2013-l3', 2, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'L3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'L3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'L3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'L3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'L3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'The poultry sector in Bhutan saw rapid progress over the years, partially fulfilling the eggs and meat requirement in the country. At the same time, as the demand for dairy products is increasing, the dairy sector in the country is not able to fulfil the dairy product requirement, resulting in imports of dairy products. As the trend in consumption of dairy products is increasing in the country, the future scope for the dairy industry stands bright. Answer the following questions.

a) Describe the possible impact of your strategies on general livestock farmers in the country. (10 marks)', 'a) Impact on livestock farmers: (1) higher milk yield per cow and a regular cash income from milk sales; (2) better household nutrition and food security; (3) employment for family members, youth and women in production, collection and processing; (4) a shift from subsistence to market-oriented farming, with stronger farmer groups and cooperatives and better access to services; (5) reduced imports, keeping money in the rural economy. Possible negative impacts: higher costs for feed and inputs and risk of debt; small farmers may gain less than commercial ones; more manure to manage; dilution of local breeds; and falling prices if supply outgrows demand - which must be planned for.', null, '[{"point": "Impact: higher milk yield and regular income, better nutrition, employment (including youth and women), import substitution; shift from subsistence to commercial farming; group/ cooperative strength; also possible negatives - higher input costs and debt, inequality between commercial and small farmers, environmental load (manure), loss of local breeds, price falls", "marks": 10}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dairy programmes and figures are given in general terms: a livestock officer should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2013-l4', 1, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'L4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'L4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'L4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'L4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'L4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'The poultry sector in Bhutan saw rapid progress over the years, partially fulfilling the eggs and meat requirement in the country. At the same time, as the demand for dairy products is increasing, the dairy sector in the country is not able to fulfil the dairy product requirement, resulting in imports of dairy products. As the trend in consumption of dairy products is increasing in the country, the future scope for the dairy industry stands bright. Answer the following questions.

b) How would you deal with excess production that may result from implementing your strategies? (10 marks)', 'b) Dealing with excess production: (1) process surplus milk into products that keep - cheese (datshi), butter, ghee, milk powder, UHT milk, yoghurt and ice cream - in group and central plants with a cold chain; (2) create institutional markets such as school feeding, the armed forces, hospitals and monasteries; (3) export to India and niche markets (organic, branded Bhutanese cheese); (4) a buy-back or price-support arrangement through cooperatives or a dairy board to stabilise prices; (5) diversify and brand products and promote milk consumption; (6) plan production with market information so supply grows with demand.', null, '[{"point": "Dealing with surplus: processing into long-shelf-life products (cheese, butter, ghee, milk powder, UHT, yoghurt), storage/ cold chain, institutional markets (schools, armed forces, hospitals, monasteries), export (India, niche/ organic), price stabilisation/ buy-back by cooperatives or a dairy board, product diversification and branding, consumer promotion, planning production to demand", "marks": 10}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Dairy programmes and figures are given in general terms: a livestock officer should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "source": {"title": "BCSE 2013 Main Examination, Technical Paper III, Animal Science", "year": 2013, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2013-l4', 2, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'L4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2013 from me_q where key = 'L4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'L4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'L4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'L4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Sheep of temperate breeds are ''short-day'' breeders. This means they come into heat mainly when', null, 'Falling day length raises melatonin, which triggers reproductive activity in sheep (and goats) in autumn; horses are long-day breeders.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Rainfall is heaviest', false, 1), ('B', 'Temperature is highest in summer', false, 2), ('C', 'Day length is increasing in spring', false, 3), ('D', 'Day length is decreasing in autumn', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The World Organisation for Animal Health (WOAH) was formerly known as', null, 'The OIE, founded in 1924, adopted the name World Organisation for Animal Health (WOAH) in 2022; it sets international animal health standards.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'APHCA', false, 1), ('B', 'OIE (Office International des Epizooties)', true, 2), ('C', 'FAO', false, 3), ('D', 'WHO', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a commercial brown-egg laying strain of poultry?', null, 'Hy-Line Brown is a brown-egg layer hybrid; White Leghorn lays white eggs and Cobb 500 and Ross 308 are broiler strains.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ross 308', false, 1), ('B', 'Cobb 500', false, 2), ('C', 'Hy-Line Brown', true, 3), ('D', 'White Leghorn', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An enriched (furnished) cage for laying hens differs from a conventional battery cage mainly because it provides', null, 'Enriched cages give more space plus a nest, perches and a litter/ scratching area so hens can show natural behaviour.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'No feeder or drinker', false, 1), ('B', 'A nest box, perch and scratching area', true, 2), ('C', 'Continuous lighting', false, 3), ('D', 'Less floor space per hen', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A heifer calf born as a twin with a bull calf, which is usually sterile, is called a', null, 'In about 90% of mixed-sex cattle twins, shared placental blood vessels let male hormones and cells reach the female, whose reproductive tract fails to develop: a freemartin.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Freemartin', true, 1), ('B', 'Gilt', false, 2), ('C', 'Springer', false, 3), ('D', 'Heifer-in-calf', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which exotic dairy breed is known for the highest butterfat percentage in its milk?', null, 'Jersey milk has about 4.8-5% fat, the highest of these; Holstein Friesians give the most milk but with about 3.5-3.7% fat.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Brown Swiss', false, 1), ('B', 'Holstein Friesian', false, 2), ('C', 'Ayrshire', false, 3), ('D', 'Jersey', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Early weaning of piglets (at about 3-5 weeks instead of 8 weeks) mainly helps the farmer to', null, 'After weaning the sow returns to heat in about 4-7 days, so early weaning shortens the farrowing interval and raises litters per sow per year.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Delay the sow''s next heat', false, 1), ('B', 'Reduce the need for creep feed', false, 2), ('C', 'Get more litters per sow per year', true, 3), ('D', 'Raise piglet birth weight', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which pig breed is white, with long body and large drooping ears, and known for good mothering ability?', null, 'The Landrace is white with long body and lop ears; Hampshire is black with a white belt, Duroc red and Large Black black with lop ears.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Landrace', true, 1), ('B', 'Duroc', false, 2), ('C', 'Hampshire', false, 3), ('D', 'Large Black', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the dairy sector, ''import substitution'' means', null, 'Import substitution replaces imported goods (e.g. milk powder, butter, cheese) with domestic production, saving foreign exchange.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'N9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Exporting all milk produced', false, 1), ('B', 'Producing at home products that were previously imported', true, 2), ('C', 'Replacing milk with other drinks', false, 3), ('D', 'Importing more milk powder', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Good heat detection is the key to the success of artificial insemination in dairy cows.

a) List the main signs of heat (oestrus) in a cow. (2 marks)', 'a) Signs of heat: the cow stands still when mounted by other cows (the surest sign); she mounts other cows; she is restless, bellows and walks more; a clear, stringy mucus hangs from the vulva, which is swollen and red; she sniffs and rests her chin on other cows; feed intake and milk yield drop; tail-head hair is ruffled.', null, '[{"point": "Standing to be mounted (the main sign); mounting others; restlessness, bellowing; clear stringy mucus from the vulva; swollen, red vulva; sniffing/ chin resting; reduced feed intake and milk; ruffled tail-head hair", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-animalsci2013-s5', 1, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S5a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Good heat detection is the key to the success of artificial insemination in dairy cows.

b) Describe two ways a farmer can improve heat detection. (2 marks)', 'b) (1) Watch the cows carefully at least two or three times a day for 20-30 minutes, especially early morning and late evening, when most heat behaviour is seen. (2) Keep breeding records so the next heat (18-24 days later) is expected; use tail paint or chalk, heat-mount detectors or a teaser bull; provide good footing, light and nutrition so cows show heat clearly.', null, '[{"point": "Any two, 1 each: observe cows at least 2-3 times a day for 20-30 minutes (early morning, late evening); keep breeding records and expect heat 18-24 days after the last; tail paint/ chalk or heat-mount detectors; teaser bull; good lighting, non-slip floor and good nutrition so heat is shown", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-animalsci2013-s5', 2, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S5b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S5b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Good heat detection is the key to the success of artificial insemination in dairy cows.

c) What is the ''AM-PM rule'' for the timing of insemination, and why does timing matter? (2 marks)', 'c) The AM-PM rule: a cow first seen in standing heat in the morning is inseminated in the afternoon/ evening of the same day; one first seen in the evening is inseminated the next morning. Ovulation takes place about 10-14 hours after the end of standing heat; sperm need several hours in the tract to become capable of fertilising and the egg lives only a short time, so insemination too early or too late lowers the conception rate.', null, '[{"point": "Cows first seen in standing heat in the morning are inseminated the same evening, those seen in the evening the next morning; semen must meet the egg at ovulation (about 10-14 hours after the end of heat), so too early or too late lowers conception", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-animalsci2013-s5', 3, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S5c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S5c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S5c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S5c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Day-old chicks need careful brooding during their first weeks.

a) What is brooding, and what temperature is needed under the brooder in the first week? (2 marks)', 'a) Brooding is the care of young chicks with artificial heat (brooders, lamps, heaters) until they can keep their own body temperature, usually the first 3-4 weeks. In the first week the temperature at chick level should be about 32-35 C, then lowered by about 2-3 C each week until about 21-24 C.', null, '[{"point": "Providing artificial heat (and care) to young chicks until they can regulate their body temperature; about 32-35 C at chick level in week 1, reduced by about 2-3 C a week to about 21-24 C", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-animalsci2013-s6', 1, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S6a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S6a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S6a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S6a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Day-old chicks need careful brooding during their first weeks.

b) How can a farmer judge from the chicks'' behaviour whether the temperature is right? (2 marks)', 'b) Watch the chicks: if they crowd under the heat source and chirp loudly, it is too cold; if they move away to the edges, pant with open beaks and hold their wings out, it is too hot; if they bunch on one side, there is a draught; if they are evenly spread, active, eating, drinking and quiet, the temperature is right.', null, '[{"point": "Too cold: chicks crowd under the heat source and chirp loudly; too hot: they move away to the edges, pant and spread wings; draught: huddle on one side; right: evenly spread, active, eating and drinking, quiet", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-animalsci2013-s6', 2, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S6b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S6b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S6b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S6b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Day-old chicks need careful brooding during their first weeks.

c) List four management practices to prepare for the arrival of day-old chicks. (2 marks)', 'c) (1) Clean and disinfect the house and equipment and rest it before arrival; (2) spread dry, clean litter (sawdust or rice husk) 5-8 cm deep and set up a chick guard ring; (3) switch on the brooder 12-24 hours before arrival to warm the house and litter; (4) put out feeders with chick starter and drinkers with clean, lukewarm water (glucose and vitamins); also provide continuous light the first days, a footbath and a vaccination plan.', null, '[{"point": "Any four, 0.5 each: clean and disinfect house and equipment, rest period; fresh, dry litter 5-8 cm deep; brooder guard/ chick ring; switch on brooder 12-24 h before arrival; feeders and drinkers ready (chick starter, clean water with glucose/ vitamins); lighting; footbath and biosecurity; vaccination plan", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2013, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-animalsci2013-s6', 3, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S6c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S6c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S6c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S6c';
commit;

-- ME Paper III (Technical, Animal Science): BCSE 2015, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'animal-science', 'Animal Science' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'animal-science') is null then raise exception 'unknown specialisation animal-science'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An animal whose body temperature changes with the temperature of its surroundings is called:', null, 'A poikilotherm (ectotherm, ''cold-blooded'') has a body temperature that varies with its surroundings; endotherms/ homeotherms keep it constant.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Poikilotherm', true, 1), ('B', 'Vertebrate', false, 2), ('C', 'Homeotherm', false, 3), ('D', 'Endotherm', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A milky white substance produced by worker honey bees and fed to larvae which are being raised as potential queen bees is called:', null, 'Royal jelly is secreted by the hypopharyngeal glands of young worker bees and fed to queen larvae.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Jelly Bean', false, 1), ('B', 'Royal Jelly', true, 2), ('C', 'Nectar', false, 3), ('D', 'Honey', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The application of estrous synchronization in cattle enables improvement in genetic base of the herd. Which of the following two hormones are used in estrus synchronization?', null, 'Standard protocols (e.g. Ovsynch: GnRH - PGF2a - GnRH) use prostaglandin F2a and GnRH to synchronise oestrus and ovulation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'GnRH + bGH', false, 1), ('B', 'PGF2α & LH', false, 2), ('C', 'PGF2α & GnRH', true, 3), ('D', 'GnRH & LH', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A potential poultry farmer has established a deep litter house measuring 4m by 9m for layer birds. Considering the optimal space requirement for birds, what would be the total layer stock you would advise in the above space?', null, '36 m2 is about 390 sq ft; at about 1.5-2 sq ft (0.14-0.19 m2) per layer on deep litter the house holds roughly 190-260 birds.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '350 - 420', false, 1), ('B', '270 - 340', false, 2), ('C', '180 - 250', true, 3), ('D', '430 - 500', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A farmer complains of fishes dying in his backyard freshwater pond. On closer observation, you find that the pH of the water is abnormally high causing the death of fishes. What would be your immediate and long term recommendations for the farmer?', null, 'Alum (aluminium sulphate) quickly lowers a high pond pH; decomposing organic manure releases CO2 and organic acids, which keep pH down in the long term.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Alum and decomposable organic fertilizer', true, 1), ('B', 'Boric acid and borate chloride', false, 2), ('C', 'Sodium bicarbonate and chemical fertilizer', false, 3), ('D', 'Calcium carbonate and lime stones', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Frankfurter, Salami, Bratwurst and Pepperoni are the types of:', null, 'Frankfurter, salami, bratwurst and pepperoni are all sausages.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sausages', true, 1), ('B', 'Bacon', false, 2), ('C', 'Cheese', false, 3), ('D', 'Casings', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The National Dairy Development Centre plans to establish pasture on 2 acres of land at Yusipang (below the NDDC office complex, altitude 2500 masl). What pasture species combination would you advise?', null, 'At 2500 masl temperate grasses are suitable: cocksfoot and Italian ryegrass (usually with white clover). Ruzi and paspalum are tropical/ subtropical, and molasses is not a pasture plant.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'White clover and paspalum', false, 1), ('B', 'Tall fescue and molasses', false, 2), ('C', 'Ruzi and red clover', false, 3), ('D', 'Cock''s foot and Italian rye grass', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A farmer from Damthang (altitude 2300 masl) complains of broiler mortality in his farm. Investigation findings show that the broiler stock has pulmonary hypertension secondary to high altitude-associated hypoxia: What is the condition called:', null, 'High-altitude hypoxia causes pulmonary hypertension, right heart failure and fluid in the abdomen: ascites syndrome (water belly).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'New World Screwworm', false, 1), ('B', 'Raillietiniasis', false, 2), ('C', 'Ascites Syndrome', true, 3), ('D', 'Angara disease', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Data can be plotted in a frequency distribution to show the general shape of the distribution and represent the "center" of the distribution. These statistics are commonly referred to as measures of central tendency. Which of the following is not a measure of central tendency?', null, 'Mean, median and mode are measures of central tendency; standard deviation measures dispersion.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mode', false, 1), ('B', 'Mean', false, 2), ('C', 'Median', false, 3), ('D', 'Standard deviation', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Fermented, high-moisture stored fodder made from grass crops such as maize or sorghum using the entire green plant that can be fed to ruminants is called?', null, 'Silage is green whole-crop fodder (maize, sorghum, grass) fermented anaerobically and stored moist; ensilage is the process, haylage is wilted, drier grass silage.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Haylage', false, 1), ('B', 'Ensilage', false, 2), ('C', 'Silage', true, 3), ('D', 'Roughage', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Xylazine: Ketamine can be used as an effective restraint anesthesia for translocation of wild animals at 1:2 combination. Xylazine is available as 10% xylazine hydrochloride and ketamine as 100mg/ml solution. With the dose rate of 2.2 mg/kg xylazine and 4.4 mg/kg ketamine, what volume of mixture is required for a bear weighing 60 kg?', null, 'Xylazine 2.2 x 60 = 132 mg = 1.32 ml of 10% (100 mg/ml); ketamine 4.4 x 60 = 264 mg = 2.64 ml; total 3.96 ml.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6.69 ml', false, 1), ('B', '3.96 ml', true, 2), ('C', '1.54 ml', false, 3), ('D', '5.48 ml', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A method of crossing of a hybrid with one of its parents or an individual genetically similar to its parent, in order to achieve offspring with a genetic identity which is closer to that of the parent is called:', null, 'Crossing a hybrid back to one of its parents (or a genotype like it) is backcrossing.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Out crossing', false, 1), ('B', 'Inbreeding', false, 2), ('C', 'Cross breeding', false, 3), ('D', 'Backcrossing', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'You are asked to estimate the point prevalence of abortion in dairy cattle supplied to different Dzongkhags over the last ten years through ABSD program. What type of study would you conduct?', null, 'Point prevalence (proportion affected at one point in time) is estimated by a cross-sectional study.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Case control study', false, 1), ('B', 'Cohort study', false, 2), ('C', 'Cross sectional study', true, 3), ('D', 'Longitudinal study', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following production system is against the animal welfare standards?', null, 'Battery cages restrict movement and natural behaviour (dust-bathing, nesting) and are against animal welfare standards; they are banned in the EU.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Swine Bio-farming', false, 1), ('B', 'Free range poultry', false, 2), ('C', 'Backyard dairy', false, 3), ('D', 'Battery cage poultry', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An herbivore is an animal that', null, 'A herbivore eats only plants; an animal eating both plants and meat is an omnivore.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Only eats plants', true, 1), ('B', 'Only eats protein', false, 2), ('C', 'Eats plant matter and meat', false, 3), ('D', 'Only eats meat', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A poultry farmer at Genekha reports high mortality in his broiler farm during winter. On investigation, you find that the intensive broiler farm has inadequate ventilation. Most of the dead and sick broilers show a distended abdomen. Answer the following questions.

a) Diagnose the disease. (1.2 marks)', 'a) Ascites syndrome (pulmonary hypertension syndrome, ''water belly''). At Genekha''s altitude the air has less oxygen, and in winter the farmer closed the house for warmth, so poor ventilation added CO2, ammonia and dust. Fast-growing broilers then cannot get enough oxygen, the pressure in the lung vessels rises, the right side of the heart fails and fluid collects in the abdomen.', null, '[{"point": "Ascites syndrome (pulmonary hypertension syndrome, ''water belly''), due to hypoxia from altitude and poor ventilation in cold weather", "marks": 1.2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.2,
    129, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2015-s1', 1, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 0.7, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A poultry farmer at Genekha reports high mortality in his broiler farm during winter. On investigation, you find that the intensive broiler farm has inadequate ventilation. Most of the dead and sick broilers show a distended abdomen. Answer the following questions.

b) How will you confirm your field diagnosis? (1.2 marks)', 'b) Confirm by post-mortem examination: straw-coloured fluid and fibrin clots in the abdominal cavity, an enlarged, flabby heart with a dilated and thickened right ventricle (right ventricle to total ventricle weight ratio above about 0.25-0.28), and congested, oedematous lungs and liver. Laboratory tests can rule out infectious causes.', null, '[{"point": "Post-mortem: yellowish fluid/ clots in the abdomen, enlarged flabby heart with dilated/ thick right ventricle (RV:total ventricle ratio above about 0.25-0.28), congested lungs and liver; rule out infections by laboratory tests", "marks": 1.2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.2,
    129, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2015-s1', 2, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 0.7, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A poultry farmer at Genekha reports high mortality in his broiler farm during winter. On investigation, you find that the intensive broiler farm has inadequate ventilation. Most of the dead and sick broilers show a distended abdomen. Answer the following questions.

c) What are the possible preventive and control measures for this disease? (3.6 marks)', 'c) Prevention and control: (1) improve ventilation to remove CO2, ammonia and moisture while keeping the birds warm, e.g. with controlled side curtains and heaters that vent fumes outside; (2) slow early growth by mild feed restriction, mash instead of pellets, lower-energy diets or a lighting programme; (3) correct brooding temperature to avoid chilling; (4) lower stocking density; (5) avoid excess salt in feed and water; (6) supplement vitamins C and E and selenium; (7) use ascites-resistant or slower-growing strains at high altitude; (8) keep litter dry and clean, and cull and dispose of affected birds properly.', null, '[{"point": "Any six, 0.6 each: ventilation that removes CO2, ammonia and moisture while keeping birds warm (avoid fuel heaters without exhaust); slow early growth (feed restriction, mash instead of pellets, lighting programme); proper brooding temperature; lower stocking density; avoid excess salt; vitamins C/ E and selenium; ascites-resistant/ slower-growing strains; good litter and hygiene; remove and dispose of affected birds", "marks": 3.6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3.6,
    388, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2015-s1', 3, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.0999999999999996, 1 from me_q where key = 'S1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Fifteen farmers of Dolepchen under Dorona Gewog, Dagana qualified for a BOIC (Business Opportunity and Information Centre) loan to start dairy farming. Dolepchen is a flat valley at 1400 masl, but there is no road connectivity: it takes the locals one day to reach the gewog office. Answer the following questions.

a) What pasture species development would you advise for the group? (1.2 marks)', 'a) At about 1400 masl (warm temperate to subtropical) I would advise improved pasture of Setaria and Congo signal (Ruzi) or Napier/ hybrid Napier for cutting, mixed with legumes such as Desmodium and stylo (white clover in cooler places), plus winter fodder (oats or Italian ryegrass) and fodder trees on bunds, developed as group plots near the homesteads.', null, '[{"point": "Species for 1400 m (warm temperate/ subtropical): grasses such as Setaria, Napier/ hybrid Napier, Congo signal (Ruzi), Italian ryegrass/ oats in winter, with legumes (Desmodium, stylo, white clover); fodder trees; group pasture plots", "marks": 1.2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.2,
    129, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Pasture species for 1400 masl and the product choice should be checked by a livestock officer."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2015-s2', 1, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 0.7, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Fifteen farmers of Dolepchen under Dorona Gewog, Dagana qualified for a BOIC (Business Opportunity and Information Centre) loan to start dairy farming. Dolepchen is a flat valley at 1400 masl, but there is no road connectivity: it takes the locals one day to reach the gewog office. Answer the following questions.

b) Which dairy processing equipment will you prioritise for the group? (1.2 marks)', 'b) Simple manual equipment that needs no road or electricity: a cream separator, butter churn, ghee kettle, cheese (datshi) moulds and press, and good milk cans and strainers.', null, '[{"point": "Cream separator, butter churn, ghee/ boiling kettle, cheese (datshi) moulds and press, milk cans and strainers (all manual, no power or road)", "marks": 1.2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.2,
    129, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Pasture species for 1400 masl and the product choice should be checked by a livestock officer."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2015-s2', 2, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 0.7, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Fifteen farmers of Dolepchen under Dorona Gewog, Dagana qualified for a BOIC (Business Opportunity and Information Centre) loan to start dairy farming. Dolepchen is a flat valley at 1400 masl, but there is no road connectivity: it takes the locals one day to reach the gewog office. Answer the following questions.

c) What dairy product should the farmers focus on, and why? (2.4 marks)', 'c) The group should focus on butter (and ghee) and local cheese (datshi or dried chhurpi). Without a road, fresh milk cannot reach a market before it spoils, whereas butter, ghee and cheese keep without refrigeration, are light and compact enough to carry for a day, have strong local demand and fetch good prices. Buttermilk and whey can be used at home or fed to animals.', null, '[{"point": "Butter (and ghee) and local cheese (datshi/ chhurpi): long shelf life without cold chain, light and compact to carry for a day, strong local demand and good price; fresh milk would spoil and cannot be marketed", "marks": 2.4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.4,
    259, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Pasture species for 1400 masl and the product choice should be checked by a livestock officer."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2015-s2', 3, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.4, 1 from me_q where key = 'S2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Fifteen farmers of Dolepchen under Dorona Gewog, Dagana qualified for a BOIC (Business Opportunity and Information Centre) loan to start dairy farming. Dolepchen is a flat valley at 1400 masl, but there is no road connectivity: it takes the locals one day to reach the gewog office. Answer the following questions.

d) Briefly outline your breeding plan for the dairy animals. (1.2 marks)', 'd) Breeding plan: upgrade the local cattle by crossing with Jersey, which suits the climate and terrain. Use AI where a technician and liquid nitrogen can reach the village; otherwise place a government-supplied Jersey breeding bull with the group, exchange it every few years to avoid inbreeding, select good heifers for replacement and keep breeding records.', null, '[{"point": "Upgrade local cows with Jersey (suited to the climate and terrain) by AI where an AI technician and nitrogen can reach, otherwise a supplied Jersey breeding bull shared by the group, rotated to avoid inbreeding; select heifers and keep records", "marks": 1.2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.2,
    129, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Pasture species for 1400 masl and the product choice should be checked by a livestock officer."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2015-s2', 4, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S2d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S2d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 0.7, 1 from me_q where key = 'S2d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The National Cattle Identification System (NCIS) developed by the National Dairy Development Centre, Yusipang is under trial in selected cattle farms. Although NCIS has no provision to record the health status of an animal, a provision to link with TADinfo is kept open. Answer the following questions.

a) What identification mark does NCIS use? (1.2 marks)', 'a) NCIS identifies each animal with a numbered ear tag carrying a unique identification number, which is entered with the owner''s details in the database.', null, '[{"point": "Numbered ear tags carrying a unique identification number for each animal", "marks": 1.2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.2,
    129, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["NCIS and TADinfo details could not be confirmed on the web: an expert should check the tag type and the full form of TADinfo."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2015-s3', 1, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 0.7, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The National Cattle Identification System (NCIS) developed by the National Dairy Development Centre, Yusipang is under trial in selected cattle farms. Although NCIS has no provision to record the health status of an animal, a provision to link with TADinfo is kept open. Answer the following questions.

b) What is the full form of TADinfo? (1.2 marks)', 'b) TADinfo stands for Transboundary Animal Disease Information system, the disease-information database used by the veterinary services.', null, '[{"point": "Transboundary Animal Disease Information system", "marks": 1.2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.2,
    129, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["NCIS and TADinfo details could not be confirmed on the web: an expert should check the tag type and the full form of TADinfo."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2015-s3', 2, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 0.7, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The National Cattle Identification System (NCIS) developed by the National Dairy Development Centre, Yusipang is under trial in selected cattle farms. Although NCIS has no provision to record the health status of an animal, a provision to link with TADinfo is kept open. Answer the following questions.

c) Why is NCIS needed? List at least two advantages of NCIS. (2.4 marks)', 'c) NCIS is needed because Bhutan had no reliable way to identify individual cattle. Advantages: (1) traceability - the origin and movement of animals and their products can be traced in disease outbreaks and for food safety; (2) proof of ownership, which helps against theft, abandoned and stray cattle, and with insurance or compensation; (3) breeding and production records (parentage, AI, calving, milk yield) for genetic improvement; (4) accurate numbers for planning and targeting services such as vaccination.', null, '[{"point": "Any two advantages, 1.2 each: traceability of animals and products (disease control, food safety); ownership proof and theft/ stray cattle control; breeding and production records (pedigree, AI, milk) for genetic improvement; planning, census and targeting of services; insurance and compensation claims", "marks": 2.4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.4,
    259, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["NCIS and TADinfo details could not be confirmed on the web: an expert should check the tag type and the full form of TADinfo."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2015-s3', 3, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.4, 1 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The National Cattle Identification System (NCIS) developed by the National Dairy Development Centre, Yusipang is under trial in selected cattle farms. Although NCIS has no provision to record the health status of an animal, a provision to link with TADinfo is kept open. Answer the following questions.

d) What could be the possible hindrances to identifying all cattle in Bhutan? (1.2 marks)', 'd) Hindrances: cattle are scattered across remote villages and some herds migrate or graze freely in forests; tags can be lost or removed; tagging and data entry need staff, money and internet connectivity; and some farmers may be reluctant to tag animals for cultural or religious reasons or fear of taxes.', null, '[{"point": "Any one or more: remote and scattered herds, free grazing and migratory herds, tag loss/ removal, cost and staff, farmers'' reluctance/ religious beliefs, poor connectivity for data entry", "marks": 1.2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.2,
    129, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["NCIS and TADinfo details could not be confirmed on the web: an expert should check the tag type and the full form of TADinfo."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2015-s3', 4, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S3d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S3d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 0.7, 1 from me_q where key = 'S3d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A farmer in lower Zhemgang reported the death of one of his milking cows amidst an anthrax outbreak in the area. The visiting team from the RLDC suspects anthrax on physical examination, but the farmer denies it and insists that the animal died of strangulation while tethered. The farmer is reluctant to dispose of the carcass as advised and intends to consume the meat. Answer the following questions.

a) Will you allow the farmer to consume the meat? (1.2 marks)', 'a) No. Anthrax is a serious zoonotic disease; eating meat from an infected animal can cause intestinal anthrax and handling it cutaneous anthrax. A carcass suspected of anthrax must not be opened (opening releases spores that survive in soil for decades); it should be buried deep with lime or burned under supervision.', null, '[{"point": "No: anthrax is a zoonosis; meat from an animal suspected of anthrax is unfit and dangerous (cutaneous/ intestinal anthrax); the carcass must not be opened but buried deep with lime or burned", "marks": 1.2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.2,
    129, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Legal provisions given in general terms (Livestock Act of Bhutan 2001, Livestock Rules and Regulations 2017, Food Act of Bhutan 2005): an expert should confirm the sections."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2015-s4', 1, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 0.7, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A farmer in lower Zhemgang reported the death of one of his milking cows amidst an anthrax outbreak in the area. The visiting team from the RLDC suspects anthrax on physical examination, but the farmer denies it and insists that the animal died of strangulation while tethered. The farmer is reluctant to dispose of the carcass as advised and intends to consume the meat. Answer the following questions.

b) Whom do you report to if the farmer is adamant, and why? (2.4 marks)', 'b) I would report to the Dzongkhag Livestock Officer and the RLDC, to BAFRA (food safety), and to the Gup and Dzongkhag administration, with the health centre informed. They have the legal authority to enforce carcass disposal, quarantine and movement restrictions, to protect the farmer''s family and neighbours, and to trace and treat anyone exposed.', null, '[{"point": "Report to the Dzongkhag Livestock Officer/ RLDC and BAFRA (food safety authority), and the local leaders (Gup) and Dzongkhag administration (and health staff): they have legal authority to enforce disposal and restrict movement, and can protect public health and trace people exposed", "marks": 2.4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.4,
    259, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Legal provisions given in general terms (Livestock Act of Bhutan 2001, Livestock Rules and Regulations 2017, Food Act of Bhutan 2005): an expert should confirm the sections."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2015-s4', 2, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.4, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A farmer in lower Zhemgang reported the death of one of his milking cows amidst an anthrax outbreak in the area. The visiting team from the RLDC suspects anthrax on physical examination, but the farmer denies it and insists that the animal died of strangulation while tethered. The farmer is reluctant to dispose of the carcass as advised and intends to consume the meat. Answer the following questions.

c) What legal provisions are available if this becomes a legal case? (1.2 marks)', 'c) The Livestock Act of Bhutan 2001 and the Livestock Rules and Regulations made under it (control of notifiable diseases, compulsory disposal of carcasses, penalties for not complying), the Food Act of Bhutan 2005 (consumption or sale of unfit meat), and general public health and penal provisions.', null, '[{"point": "Livestock Act of Bhutan 2001 and Livestock Rules and Regulations (notifiable disease control, carcass disposal, penalties), Food Act of Bhutan (sale/ consumption of unfit meat), and Penal Code/ public health provisions", "marks": 1.2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.2,
    129, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Legal provisions given in general terms (Livestock Act of Bhutan 2001, Livestock Rules and Regulations 2017, Food Act of Bhutan 2005): an expert should confirm the sections."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2015-s4', 3, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S4c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S4c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 0.7, 1 from me_q where key = 'S4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A farmer in lower Zhemgang reported the death of one of his milking cows amidst an anthrax outbreak in the area. The visiting team from the RLDC suspects anthrax on physical examination, but the farmer denies it and insists that the animal died of strangulation while tethered. The farmer is reluctant to dispose of the carcass as advised and intends to consume the meat. Answer the following questions.

d) What options are available to prevent this disease at the farmers'' level? (1.2 marks)', 'd) Vaccinate cattle against anthrax every year in endemic areas; report sudden deaths at once; never open, sell or eat animals that die suddenly; dispose of carcasses safely; and avoid grazing animals in known infected spots.', null, '[{"point": "Annual anthrax vaccination of cattle in endemic areas, prompt reporting of sudden deaths, not opening or eating carcasses, safe disposal, avoiding grazing in known infected spots", "marks": 1.2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.2,
    129, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Legal provisions given in general terms (Livestock Act of Bhutan 2001, Livestock Rules and Regulations 2017, Food Act of Bhutan 2005): an expert should confirm the sections."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2015-s4', 4, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S4d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S4d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 0.7, 1 from me_q where key = 'S4d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'In 2012, imports of livestock products reached Nu. 1.7 billion. This prompted the Royal Government of Bhutan to invest to achieve greater self-sufficiency in livestock products. Accordingly, the Department of Livestock was allotted 887 acres of government land (gentle slope with rivers on either side) at Samrang to establish livestock mega farms. The Department planned to establish a 50-acre fish farm, a 100-cow dairy unit, a 500-head goat farm, a 10 000-bird broiler farm, a 5 000-bird layer farm, a 100-head buffalo farm and a product processing centre. Answer the following questions.

a) Considering biosecurity, waste flow and disease transmission between farms, carefully lay out the location of the above farms with justifications. (15 marks)', 'a) Layout principles: keep each species unit separate, with distance, fencing and buffer vegetation between them; put the most disease-sensitive and most valuable stock highest and upwind; use one-way, separate ''clean'' and ''dirty'' routes for people, feed, animals and waste; have one controlled entrance with a vehicle wheel dip, footbaths, change rooms and a quarantine/ isolation unit near the gate; and let waste flow by gravity downhill to treatment, away from the rivers.
Proposed layout on the gentle slope:
1. Poultry (broiler and layer) on the upper, upwind part, furthest from the other species and the public road, because poultry diseases (avian influenza, Newcastle disease) spread fast and by air; the layer and broiler farms several hundred metres apart, each run all-in all-out, since birds of different ages must not mix.
2. Dairy (100 cows) and buffalo (100 heads) on the middle slopes on the gentlest land, next to the pasture and fodder plots, with cattle and buffalo in separate units (shared diseases such as FMD, HS and brucellosis) and calf/ young stock pens upwind of adults.
3. Goats (500) on the drier, steeper part near shrubs for browse, separated from cattle and buffalo.
4. Fish ponds (50 acres) on the lowest flat land near the rivers, where water can be drawn from upstream and drained back after settling; ponds can use treated manure or biogas slurry as fertiliser, but raw effluent must not enter them or the rivers.
5. Manure storage, composting and biogas plant, and the carcass disposal pit/ incinerator, below the livestock units and downwind, away from water sources, with buffer strips along the rivers.
Justification: this arrangement limits disease spread between species, lets waste move downhill to treatment instead of across clean areas, protects the rivers and the fish from contamination, and gives each unit its own access for feed and animals.', null, '[{"point": "Principles: separate species units with distances/ buffers and fencing; poultry (most disease-sensitive, e.g. avian influenza, Newcastle) on the highest, upwind, most isolated part, layers and broilers apart (different ages, all-in all-out); young/ breeding stock above adult stock; one-way traffic of people, feed and vehicles, entry gates with footbaths/ wheel dips, quarantine/ isolation pens near the entrance", "marks": 6}, {"point": "Placement: poultry upslope/ upwind; dairy and buffalo in the middle on gentler land near pasture (buffalo separated from cattle), goats on drier sloping land near browse; fish ponds at the lowest part near the rivers, receiving treated manure/ nutrients but protected from raw effluent; manure/ compost, biogas and carcass disposal downslope and downwind, away from rivers and water intakes, with drainage control", "marks": 6}, {"point": "Justification of waste flow and water: gravity flow of waste downhill to treatment, no contamination of rivers (buffer strip), clean water from upstream, roads separating clean and dirty routes", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Land, fodder and feed quantities are illustrative estimates: an expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2015-l1', 1, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'L1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'L1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'L1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'L1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'In 2012, imports of livestock products reached Nu. 1.7 billion. This prompted the Royal Government of Bhutan to invest to achieve greater self-sufficiency in livestock products. Accordingly, the Department of Livestock was allotted 887 acres of government land (gentle slope with rivers on either side) at Samrang to establish livestock mega farms. The Department planned to establish a 50-acre fish farm, a 100-cow dairy unit, a 500-head goat farm, a 10 000-bird broiler farm, a 5 000-bird layer farm, a 100-head buffalo farm and a product processing centre. Answer the following questions.

b) Where would you place the product processing centre and why? (5 marks)', 'b) I would place the product processing centre near the main entrance and the access road, outside the farms'' biosecurity zone but close enough to the units: milk, meat, eggs and fish can be brought in quickly and products dispatched to market without trucks entering the farm area. It should be on clean, well-drained, flood-free land with good water and power supply, upwind of manure and compost areas, with its own waste-water treatment.', null, '[{"point": "Processing centre at the entrance/ near the main road, outside the production biosecurity zone but close to the units, on clean, well-drained, flood-free land with water and power, upwind of the manure and waste areas, so raw materials come in easily and products go out without trucks entering farms", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Land, fodder and feed quantities are illustrative estimates: an expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2015-l1', 2, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'L1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'L1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'L1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'L1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'In 2012, imports of livestock products reached Nu. 1.7 billion. This prompted the Royal Government of Bhutan to invest to achieve greater self-sufficiency in livestock products. Accordingly, the Department of Livestock was allotted 887 acres of government land (gentle slope with rivers on either side) at Samrang to establish livestock mega farms. The Department planned to establish a 50-acre fish farm, a 100-cow dairy unit, a 500-head goat farm, a 10 000-bird broiler farm, a 5 000-bird layer farm, a 100-head buffalo farm and a product processing centre. Answer the following questions.

a) How much land would you allot for pasture development? What pasture would you recommend? (7 marks)', 'a) Land for pasture: the large ruminants need about 40 kg of green fodder per head a day and goats about 5 kg: (100 cows + 100 buffalo) x 40 kg + 500 goats x 5 kg = about 10.5 tonnes a day, or about 3 800 tonnes a year. Well-managed improved tropical grasses yield about 100-150 tonnes of green fodder per hectare a year, so 25-40 ha (about 60-100 acres) of intensive cut-and-carry fodder is needed. Adding grazing paddocks, land for silage crops and a margin for the dry season, I would allot about 100-150 acres of the 887 acres to pasture and fodder.
Species for warm, subtropical Samrang: hybrid Napier and Guinea grass for cutting; Congo signal (Ruzi), Setaria and Paspalum for grazing; legumes such as stylo and Desmodium to raise protein; fodder trees (Leucaena, Ficus) for the goats; and maize or sorghum for silage for the dry season.', null, '[{"point": "Calculation: green fodder need about 40 kg/day per cow or buffalo and about 5 kg per goat: (100 + 100) x 40 + 500 x 5 = about 10.5 t/day = about 3 800 t/year; improved tropical grasses yield about 100-150 t/ha/year, so about 25-40 ha (60-100 acres) of cut-and-carry fodder, plus grazing and a margin for the dry season and conservation: about 100-150 acres", "marks": 4}, {"point": "Species for subtropical Samrang: hybrid Napier, Guinea, Congo signal (Ruzi), Setaria, Paspalum, with legumes (stylo, Desmodium), fodder trees (Leucaena, Ficus) for goats, maize/ sorghum for silage", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Land, fodder and feed quantities are illustrative estimates: an expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2015-l2', 1, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'L2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'L2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'L2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'L2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'L2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'In 2012, imports of livestock products reached Nu. 1.7 billion. This prompted the Royal Government of Bhutan to invest to achieve greater self-sufficiency in livestock products. Accordingly, the Department of Livestock was allotted 887 acres of government land (gentle slope with rivers on either side) at Samrang to establish livestock mega farms. The Department planned to establish a 50-acre fish farm, a 100-cow dairy unit, a 500-head goat farm, a 10 000-bird broiler farm, a 5 000-bird layer farm, a 100-head buffalo farm and a product processing centre. Answer the following questions.

b) Justify whether setting up a feed plant at the site is economically viable. (7 marks)', 'b) Feed plant: estimated annual concentrate need - broilers about 10 000 birds x 3.5-4 kg x 5-6 batches = about 200 tonnes; layers 5 000 x about 115 g x 365 days = about 210 tonnes; dairy, buffalo and goat concentrate and fish feed about 200-300 tonnes; total roughly 600-700 tonnes a year. This is small for a feed mill, which needs steady throughput to cover the cost of machinery, staff and power. A plant is economically viable only if (1) it also sells feed to farmers and other farms in the eastern region, (2) raw materials such as maize, rice bran and oil cakes can be sourced locally or cheaply, (3) there is skilled management and quality control. Otherwise it is cheaper to start with a small mixing unit for on-farm rations and buy commercial poultry feed, expanding to a full plant when regional demand is secured. The saving in transport from the border and the support it could give to maize growers in the east are arguments in its favour.', null, '[{"point": "Demand estimate: broilers about 10 000 x 3.5-4 kg feed x 5-6 batches = about 200 t; layers 5 000 x about 0.115 kg x 365 = about 210 t; dairy/ buffalo concentrate and fish feed about 200-300 t: total roughly 600-700 t/year - too small alone for an economical mill; viable only if it also supplies farmers in the eastern region, uses local maize/ by-products, has steady raw material and quality control; otherwise buy feed or start with a small mixing unit", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Land, fodder and feed quantities are illustrative estimates: an expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2015-l2', 2, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'L2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'L2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'L2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'L2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'L2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'In 2012, imports of livestock products reached Nu. 1.7 billion. This prompted the Royal Government of Bhutan to invest to achieve greater self-sufficiency in livestock products. Accordingly, the Department of Livestock was allotted 887 acres of government land (gentle slope with rivers on either side) at Samrang to establish livestock mega farms. The Department planned to establish a 50-acre fish farm, a 100-cow dairy unit, a 500-head goat farm, a 10 000-bird broiler farm, a 5 000-bird layer farm, a 100-head buffalo farm and a product processing centre. Answer the following questions.

c) Discuss a marketing strategy for the livestock products coming out of Samrang. (6 marks)', 'c) Marketing strategy: build a recognisable brand for Samrang products with quality and food safety certification; target eastern towns, Thimphu and Phuentsholing, and institutions such as schools, hospitals, the armed forces and hotels through supply contracts; invest in a cold chain and refrigerated transport; process products with a longer shelf life (pasteurised milk, cheese, butter, dressed and frozen chicken, smoked fish); price competitively against imports and promote ''buy Bhutanese''; use retailers, the Food Corporation of Bhutan, farm outlets and online ordering; and keep records of demand to plan production.', null, '[{"point": "Marketing: brand (e.g. Samrang/ Bhutanese), quality and food safety certification, targeting eastern towns, Thimphu/ Phuentsholing and institutions (schools, hospitals, armed forces, hotels), cold chain and transport, processing for shelf life, contracts with retailers/ FCB, import substitution and competitive prices, promotion and outlets", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Land, fodder and feed quantities are illustrative estimates: an expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2015-l2', 3, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'L2c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'L2c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'L2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'L2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'L2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Despite a livestock breed improvement programme over the last two decades, in-country availability of breeding stock of the desired quality is still a constraint. Import options are narrowing as neighbouring countries restrict the export of germplasm. In addition, importing livestock is not a good option because of the risk of introducing exotic diseases. However, new technologies that can enhance breed improvement are available. In light of these developments, answer the following questions.

a) List the major constraints faced by the breed improvement programme in the past. (10 marks)', 'a) Major constraints of the past breed improvement programme:
1. Limited supply of quality germplasm in the country - few proven bulls and semen of known merit, and dependence on imports, which are now restricted.
2. Low coverage and success of AI - steep terrain, scattered small herds, poor heat detection by farmers, irregular supply of liquid nitrogen and semen, few AI technicians, and low conception rates.
3. Poor feeding, housing and health care, so that improved crossbreds could not express their potential and farmers lost confidence.
4. No reliable animal identification, performance recording or progeny testing, so selection was weak.
5. Uncontrolled natural mating with local bulls, free grazing and inbreeding diluting genetic gains.
6. Disease risks (and quarantine) limiting the import of live animals.
7. Limited budget, infrastructure and skilled staff, and low awareness among some farmers.', null, '[{"point": "Constraints (any five, 2 each): limited quality semen/ bulls and germplasm in the country; low AI coverage and conception rate (terrain, scattered herds, poor heat detection, liquid nitrogen supply, few technicians); poor feeding and management so improved animals do not perform; lack of records/ progeny testing and animal identification; indiscriminate/ natural mating with local bulls and inbreeding; disease risk and limits on imports; farmers'' preferences/ awareness; limited budget and skilled staff", "marks": 10}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan breeding history and technologies in use are given in general terms: an expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2015-l3', 1, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'L3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'L3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'L3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'L3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'L3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Despite a livestock breed improvement programme over the last two decades, in-country availability of breeding stock of the desired quality is still a constraint. Import options are narrowing as neighbouring countries restrict the export of germplasm. In addition, importing livestock is not a good option because of the risk of introducing exotic diseases. However, new technologies that can enhance breed improvement are available. In light of these developments, answer the following questions.

b) In view of the past constraints, what breed improvement strategy would you design for dairy cattle that can show quick results? (10 marks)', 'b) Strategy for quick results in dairy cattle:
1. A clear breeding policy by zone: Jersey and Jersey crosses in low and mid altitudes, Brown Swiss crosses at higher altitudes, Holstein Friesian crosses in peri-urban commercial farms.
2. Intensify AI: oestrus synchronisation with fixed-time AI in farmer groups to raise coverage and conception; sexed semen on heifers to produce more female calves and replacement stock quickly.
3. Nucleus herds at government breeding farms using embryo transfer (MOET) to multiply elite females and produce bulls of known merit for semen and natural service.
4. Community breeding bulls in areas AI cannot reach, rotated to avoid inbreeding; castration of inferior local bulls.
5. Ear-tag identification, recording of breeding and milk yield, and selection of the best animals.
6. Support with feed and fodder, health care and credit, and organise farmers in groups with incentives so improved animals perform and gains are sustained.', null, '[{"point": "Strategy: clear breeding policy by zone (Jersey/ crosses at low-mid, Brown Swiss at higher altitude, Holstein crosses in peri-urban areas); intensify AI with oestrus synchronisation and fixed-time AI, sexed semen for heifers; nucleus herds at government farms; MOET/ embryo transfer to multiply elite females; community breeding bulls where AI is hard; identification and records; feeding/ health support; farmer groups and incentives; monitoring", "marks": 10}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan breeding history and technologies in use are given in general terms: an expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2015-l3', 2, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'L3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'L3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'L3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'L3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'L3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Despite a livestock breed improvement programme over the last two decades, in-country availability of breeding stock of the desired quality is still a constraint. Import options are narrowing as neighbouring countries restrict the export of germplasm. In addition, importing livestock is not a good option because of the risk of introducing exotic diseases. However, new technologies that can enhance breed improvement are available. In light of these developments, answer the following questions.

a) Discuss the application of new technologies for cattle breed improvement that can be applied in Bhutan. (7 marks)', 'a) New technologies for cattle breed improvement in Bhutan:
1. Artificial insemination with frozen semen of proven bulls, extended by oestrus synchronisation and fixed-time AI so that many cows are inseminated at once in remote villages.
2. Sexed semen, which gives about 90% female calves, producing replacement heifers faster and reducing unwanted male calves.
3. Multiple ovulation and embryo transfer (MOET): elite cows are superovulated, their embryos collected and transferred to local recipient cows, multiplying superior females quickly; frozen embryos can be imported instead of live animals, with far less disease risk.
4. Ovum pick-up and in-vitro fertilisation (OPU-IVF) to obtain many more embryos from elite or young females.
5. Genomic selection and DNA tests (parentage, genetic defects), with ear-tag identification and computerised recording.
6. Cryopreservation (semen and embryo banks) to conserve local breeds such as Nublang and Mithun.', null, '[{"point": "Technologies with application: AI with frozen semen; oestrus synchronisation and fixed-time AI; sexed semen (more heifers, fewer unwanted males); multiple ovulation and embryo transfer (MOET), embryo freezing and import of embryos instead of live animals (lower disease risk); ovum pick-up and in-vitro fertilisation (OPU-IVF); genomic selection/ DNA tests; cryopreservation of local breeds (Nublang, Mithun) as a gene bank; data/ ICT recording", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan breeding history and technologies in use are given in general terms: an expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2015-l4', 1, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'L4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'L4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'L4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'L4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'L4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Despite a livestock breed improvement programme over the last two decades, in-country availability of breeding stock of the desired quality is still a constraint. Import options are narrowing as neighbouring countries restrict the export of germplasm. In addition, importing livestock is not a good option because of the risk of introducing exotic diseases. However, new technologies that can enhance breed improvement are available. In light of these developments, answer the following questions.

b) Would you consider using these breed improvement technologies in swine? If yes, which technology and why? (7 marks)', 'b) Yes. Pigs have large litters and a short generation interval, so improvement spreads quickly. The most suitable technology is AI with fresh or chilled extended semen from good boars (e.g. Large Black, Duroc, Large White): it is cheap and simple, one boar can serve many sows, farmers need not keep or transport boars, and the spread of disease through boar movement is reduced. Oestrus synchronisation can plan breeding and farrowing. Frozen semen and embryo transfer work less well in pigs (lower conception, surgical transfer) and are limited to nucleus farms.', null, '[{"point": "Yes: AI with fresh/ chilled (extended) semen from boars of good breeds (Large Black, Duroc, Large White, Hampshire) - easy, cheap, short generation interval, one boar serves many sows, avoids moving boars and disease; oestrus synchronisation and planned farrowing; frozen semen/ embryo less practical in pigs (lower conception), so limited use; genetic recording", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan breeding history and technologies in use are given in general terms: an expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2015-l4', 2, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'L4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'L4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'L4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'L4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'L4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'long_answer', 'Despite a livestock breed improvement programme over the last two decades, in-country availability of breeding stock of the desired quality is still a constraint. Import options are narrowing as neighbouring countries restrict the export of germplasm. In addition, importing livestock is not a good option because of the risk of introducing exotic diseases. However, new technologies that can enhance breed improvement are available. In light of these developments, answer the following questions.

c) What strategy would you design for unproductive animals resulting from the breed improvement programme? (6 marks)', 'c) Strategy for unproductive animals: (1) reduce them at source with sexed semen, careful selection of breeding animals, castration of unwanted males and planned replacement; (2) find productive uses - draught, manure and biogas, sale to other farmers for rearing or meat where culturally acceptable; (3) set up community or government cattle shelters for old animals with cost-sharing; (4) livestock insurance and records of ownership through ear tags so that owners are accountable; (5) awareness and enforcement of rules against abandoning cattle, which otherwise become stray animals that damage crops and cause road accidents.', null, '[{"point": "Strategy: reduce their numbers at source (sexed semen, culling/ selection, castration of unwanted males, planned replacement); find uses (draught, biogas/ manure, sale to other farmers, beef/ meat where acceptable, ox-rearing for meat for non-vegetarian markets); community/ government cattle shelters for old animals with cost-sharing; insurance and records; awareness and laws against abandoning cattle (stray cattle)", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan breeding history and technologies in use are given in general terms: an expert should check them."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Animal Science", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-animalsci2015-l4', 3, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'L4c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'L4c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'L4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'L4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'L4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Using the rule that a lactating dairy cow eats dry matter equal to about 3% of her body weight, what is the daily dry matter intake of a 400 kg cow?', null, 'DMI = 3% x 400 kg = 12 kg of dry matter a day.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '30 kg', false, 1), ('B', '20 kg', false, 2), ('C', '8 kg', false, 3), ('D', '12 kg', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a bull breeding soundness evaluation, which measurement is closely related to the bull''s sperm output and is easy to take in the field?', null, 'Scrotal circumference reflects testis size and therefore daily sperm production; minimum values are set by age and breed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Body condition score', false, 1), ('B', 'Scrotal circumference', true, 2), ('C', 'Heart girth', false, 3), ('D', 'Height at withers', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'R2B (Mukteswar strain) vaccine is used in poultry against', null, 'R2B is a mesogenic Newcastle disease vaccine strain (Mukteswar), given to birds older than about 8 weeks as a booster.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fowl pox', false, 1), ('B', 'Newcastle (Ranikhet) disease', true, 2), ('C', 'Marek''s disease', false, 3), ('D', 'Infectious bursal disease', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A dairy cow produces fresh manure (dung and urine together) amounting to roughly what share of her body weight each day?', null, 'Dairy cattle excrete roughly 8-10% of body weight a day as dung plus urine (e.g. about 35 kg for a 400 kg cow).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'About 3%', false, 1), ('B', 'About 25%', false, 2), ('C', 'About 8-10%', true, 3), ('D', 'About 1%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Butter with a sharp, cheesy, soapy off-flavour caused by lipase enzymes releasing free butyric acid has developed', null, 'Lipase hydrolyses milk fat into free fatty acids such as butyric acid: hydrolytic rancidity. Oxidative rancidity gives tallowy, metallic flavours from oxygen attack on unsaturated fats.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Oxidative rancidity', false, 1), ('B', 'Hydrolytic (lipolytic) rancidity', true, 2), ('C', 'Proteolysis', false, 3), ('D', 'Caramelisation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a livestock value chain approach, ''value addition'' means', null, 'Value addition turns raw products (milk, meat, eggs) into products worth more, e.g. cheese, butter, packed and graded eggs, through processing, packaging and marketing.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lowering the price paid to farmers', false, 1), ('B', 'Raising the number of animals kept', false, 2), ('C', 'Exporting live animals only', false, 3), ('D', 'Increasing the worth of a product by processing, grading, packaging or marketing it', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A lower feed conversion ratio (FCR) in a broiler flock means that the birds', null, 'FCR = feed eaten / weight gained, so a lower FCR means better feed efficiency.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Need less feed for each kg of live weight gained', true, 1), ('B', 'Have a higher mortality', false, 2), ('C', 'Need more feed for each kg of live weight gained', false, 3), ('D', 'Eat less feed but grow more slowly', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Nipple drinkers are preferred to open water troughs in poultry houses mainly because they', null, 'Closed nipple drinkers reduce contamination and spillage, so water stays clean and litter dry, lowering disease and ammonia.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Keep water clean and the litter dry', true, 1), ('B', 'Use more water', false, 2), ('C', 'Allow birds to bathe', false, 3), ('D', 'Need no water pressure', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Livestock Act of Bhutan, under which the livestock rules and regulations are made, was enacted in', null, 'The Livestock Act of Bhutan 2001 is the parent law; the Livestock Rules and Regulations (2008, replaced in 2017) were issued under it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'N9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2008', false, 1), ('B', '2017', false, 2), ('C', '2001', true, 3), ('D', '1995', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Rinderpest was declared eradicated worldwide by the OIE (now WOAH) and FAO in', null, 'Rinderpest was declared globally eradicated in 2011, the second disease after smallpox and the first animal disease to be eradicated.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'N10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1980', false, 1), ('B', '2011', true, 2), ('C', '2020', false, 3), ('D', '1995', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The giant Himalayan honey bee, which builds large single combs on high cliffs, is', null, 'Apis laboriosa (Himalayan cliff bee) nests on cliffs at high altitude; A. florea is the dwarf bee, A. cerana the Asian hive bee and A. mellifera the European bee.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'N11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Apis laboriosa', true, 1), ('B', 'Apis mellifera', false, 2), ('C', 'Apis florea', false, 3), ('D', 'Apis cerana', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Most veterinary vaccines in a cold chain must be stored and transported at', null, 'Most vaccines are kept at +2 to +8 °C (refrigerator); some live freeze-dried vaccines may be stored frozen, but none at room temperature.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'N12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '20-25 °C', false, 1), ('B', '2-8 °C', true, 2), ('C', 'Above 30 °C', false, 3), ('D', 'Room temperature', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Lumpy skin disease (LSD) has spread to cattle in many parts of South Asia in recent years.

a) What causes LSD and how is it spread? (2 marks)', 'a) LSD is caused by lumpy skin disease virus, a capripoxvirus (family Poxviridae). It spreads mainly through biting insects - mosquitoes, stable flies and ticks - and also through movement of infected cattle, shared equipment and, less often, milk or semen.', null, '[{"point": "Lumpy skin disease virus (a capripoxvirus, Poxviridae); spread mainly by biting insects (mosquitoes, flies, ticks), also by animal movement, contaminated equipment and possibly milk/ semen", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-animalsci2015-s5', 1, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S5a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Lumpy skin disease (LSD) has spread to cattle in many parts of South Asia in recent years.

b) Describe its main clinical signs. (2 marks)', 'b) High fever, then firm, raised nodules 2-5 cm across over the skin of the whole body, swollen lymph nodes, discharge from the eyes and nose, swelling of the legs and brisket, sharp fall in milk yield, loss of condition, abortion and infertility; hides are damaged and some animals die.', null, '[{"point": "Fever, firm raised skin nodules (2-5 cm) over the body, swollen lymph nodes, nasal and eye discharge, swelling of legs/ brisket, drop in milk yield, abortion, poor hides, deaths in some", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-animalsci2015-s5', 2, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S5b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S5b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Lumpy skin disease (LSD) has spread to cattle in many parts of South Asia in recent years.

c) How is LSD prevented and controlled? (2 marks)', 'c) Vaccinate cattle (live attenuated LSD or goat pox vaccines); restrict animal movement and quarantine affected areas; control insect vectors around sheds; isolate sick animals and give supportive treatment (antibiotics for secondary infection, anti-inflammatories); disinfect equipment; report outbreaks to the veterinary authorities; and dispose of carcasses safely.', null, '[{"point": "Vaccination (homologous/ goat pox-based), movement control and quarantine, vector control, isolation and supportive treatment of sick animals, disinfection, reporting (notifiable), safe carcass disposal", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-animalsci2015-s5', 3, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S5c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S5c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S5c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S5c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Hay making helps farmers feed their animals through winter.

a) What is hay, and at what stage should the fodder be cut for good hay? (2 marks)', 'a) Hay is green fodder (grass or legumes) dried to about 15-20% moisture so that it can be stored without spoiling and fed when green fodder is scarce. Grasses should be cut at the boot to early flowering stage and legumes at early bloom: earlier cutting gives less yield, later cutting gives coarse, fibrous, less digestible hay.', null, '[{"point": "Hay is green fodder dried to about 15-20% moisture so it keeps without spoiling; cut grasses at boot to early flowering (early heading) and legumes at early bloom, when yield and quality are balanced", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-animalsci2015-s6', 1, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S6a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S6a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S6a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S6a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Hay making helps farmers feed their animals through winter.

b) Describe the steps in making good-quality hay. (2 marks)', 'b) Cut the crop in a spell of dry, sunny weather; spread it thinly and turn it once or twice so it dries evenly; rake into windrows; where weather is wet, dry it on racks or tripods; when it reaches about 15-20% moisture (stems crack when twisted), bale or stack it and store it under a roof, off the ground and away from rain. Handle legumes gently to avoid leaf loss.', null, '[{"point": "Cut in dry, sunny weather; spread and turn to dry evenly; rake into windrows; dry to about 15-20% moisture (racks/ tripods in wet areas); bale or stack and store under cover off the ground; avoid leaf loss and rain", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-animalsci2015-s6', 2, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S6b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S6b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S6b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S6b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Hay making helps farmers feed their animals through winter.

c) What are the signs of good-quality hay? (2 marks)', 'c) Good hay is green, leafy with fine stems, soft, with a pleasant fresh smell; it is free of mould, dust, weeds and foreign material, does not heat in storage, and animals eat it readily.', null, '[{"point": "Green colour, leafy with fine stems, pleasant fresh smell, soft, free of mould, dust and weeds, no heating; high palatability", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'animal-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Animal Science): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-animalsci2015-s6', 3, null, null, (select id from public.specialisations where code = 'animal-science'), null)
  returning id
)
insert into me_q select 'S6c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S6c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S6c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S6c';
commit;

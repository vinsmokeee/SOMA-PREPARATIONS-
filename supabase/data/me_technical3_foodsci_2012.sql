-- ME Paper III (Technical, Food Science): BCSE 2012, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'food-science', 'Food Science' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'food-science') is null then raise exception 'unknown specialisation food-science'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What are the respective polysaccharides that plants and animals use for storage of food energy?', null, 'Plants store energy as starch, animals as glycogen (liver and muscle).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sucrose & Glycogen', false, 1), ('B', 'Lactose & homoglycans', false, 2), ('C', 'Starch & Glycogen', true, 3), ('D', 'Maltose & Amylose', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '_____ is the complex lipids.', null, 'Phospholipids are complex (compound) lipids: fatty acids and glycerol plus a phosphate group and a base.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sterol', false, 1), ('B', 'Glycerides', false, 2), ('C', 'Vitamin A', false, 3), ('D', 'Phospholipids', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which is the target microorganism in the food processing industry because of it being the neurotoxin producer?', null, 'Clostridium botulinum produces the deadly botulinum neurotoxin; thermal processes of low-acid canned foods target its spores.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Salmonella', false, 1), ('B', 'Staphylococcus aureus', false, 2), ('C', 'Bacillus cereus', false, 3), ('D', 'Clostridium botulinum', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '_____ is the time dependent non-Newtonian fluid.', null, 'Thixotropic fluids thin with time under constant shear (ketchup, some gels): time-dependent behaviour.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ideal Bingham plastic', false, 1), ('B', 'Thixotropic', true, 2), ('C', 'Shear-thinning', false, 3), ('D', 'Shear-thickening', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which fruit is non-climacteric?', null, 'Citrus (orange) is non-climacteric; apple, mango and persimmon are climacteric.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Orange', true, 1), ('B', 'Mango', false, 2), ('C', 'Persimmon', false, 3), ('D', 'Apple', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The lipid oxidation is lesser in the water activity (aw) value range of _____', null, 'Lipid oxidation is lowest around the monolayer region (aw about 0.3-0.5); it is higher at very low and at higher aw.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above', false, 1), ('B', 'More than 0.5 aw', false, 2), ('C', 'Between 0.3 aw to 0.5 aw', true, 3), ('D', 'Less than 0.3 aw', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which enzyme is responsible for the tissue firming of fruits and vegetables?', null, 'Pectin (methyl)esterase de-esterifies pectin; the free carboxyl groups bind calcium, firming the tissue (e.g. low-temperature blanching).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Polygalacturonase', false, 1), ('B', 'Pectin esterase', true, 2), ('C', 'Amylase', false, 3), ('D', 'Lipase', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which is the secondary taste parameter?', null, 'Sweet, sour, salty and bitter are basic tastes; astringency (puckering, dry mouthfeel) is a secondary sensation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sweetness', false, 1), ('B', 'Astringency', true, 2), ('C', 'Sourness', false, 3), ('D', 'Bitterness', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which statement is correct in three steps of lipid autoxidation?', null, 'Initiation forms free (alkyl) radicals; peroxy radicals form in propagation, non-radical products in termination.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Free radical is generated in initiation step', true, 1), ('B', 'Peroxy radicals is generated in termination step', false, 2), ('C', 'Non-radical products in propagation step', false, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The fat soluble vitamin is', null, 'Retinol (vitamin A) is fat-soluble; thiamin, folic acid and niacin are water-soluble B vitamins.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Thiamin', false, 1), ('B', 'Niacin', false, 2), ('C', 'Retinol', true, 3), ('D', 'Folic acid', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If 12D process is applied while sterilizing the raw material which contains 1000 spores per container, what will be microbial numbers per container after sterilization?', null, '12D reduces the count by 10^12: 10^3 x 10^-12 = 10^-9 spores per container.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10^-3', false, 1), ('B', '10^-6', false, 2), ('C', '10^-12', false, 3), ('D', '10^-9', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which method is used for determining the nitrogen?', null, 'The Kjeldahl method determines nitrogen (protein = N x factor); Soxhlet measures fat, Gerber milk fat.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Gerber method', false, 1), ('B', 'The Kjeldahl method', true, 2), ('C', 'None of the above', false, 3), ('D', 'The Soxhlet method', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In _____, the light absorbance is measured either in a transmission mode for solutions or in a reflectance mode for solids, or even in a combination of both for dispersions.', null, 'NIR spectroscopy works in transmission (liquids), reflectance (solids) or transflectance (dispersions).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fluorescence spectroscopy', false, 1), ('B', 'Near infrared spectroscopy', true, 2), ('C', 'Microwave spectroscopy', false, 3), ('D', 'Infrared spectroscopy', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which type of reaction causes food browning by the direct heating of carbohydrates, particularly sugars and sugar syrups?', null, 'Caramelisation is browning from heating sugars alone; Maillard needs amino groups.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Oxidative browning', false, 1), ('B', 'Maillard reaction', false, 2), ('C', 'Caramelization', true, 3), ('D', 'Enzymatic browning', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '_____ is the density of material when packed or stacked', null, 'Bulk density is mass per volume of the material as packed or stacked, including the spaces between pieces.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Apparent density', false, 1), ('B', 'Bulk density', true, 2), ('C', 'True density', false, 3), ('D', 'Material density', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The deficiency caused by lack of vitamin C is _____', null, 'Vitamin C deficiency causes scurvy.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Scurvy', true, 1), ('B', 'Rickets', false, 2), ('C', 'Beriberi', false, 3), ('D', 'Pellagra', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which order of statement is correct for marketing plan development?', null, 'Segmentation, then targeting, then positioning (STP).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Market positioning, market segmentation and market targeting', false, 1), ('B', 'Market targeting, market segmentation and market positioning', false, 2), ('C', 'None of the above', false, 3), ('D', 'Market segmentation, market targeting and market positioning', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which order of statement is correct for food product development process?', null, 'Strategy, design and process development, commercialisation, then launch and post-launch review.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above', false, 1), ('B', 'Product strategy development, product design & product process development, product launch and post launch, product commercialization', false, 2), ('C', 'Product strategy development, product design & product process development, product commercialization, product launch and post launch', true, 3), ('D', 'Product design & product process development, product launch and post launch, product commercialization, product strategy development', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In water sorption isotherm, which water layer is strongly bound to the surface of the food?', null, 'Monolayer water is the most strongly bound, adsorbed directly on polar sites.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Monolayer water', true, 1), ('B', 'Multilayer water', false, 2), ('C', 'None of the above', false, 3), ('D', 'Bulk-phase water', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Cheese is one of the fermented products and it can be classified under which fermentation type?', null, 'Cheese relies on lactic acid fermentation of lactose by lactic acid bacteria.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Alcohol fermentation', false, 1), ('B', 'Bread fermentation', false, 2), ('C', 'Peptide fermentation', false, 3), ('D', 'Acid fermentation', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '_____ is one of the essential amino acids required for the maintenance of nitrogen balance', null, 'Lysine is essential; alanine, glycine and proline are made by the body.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lysine', true, 1), ('B', 'Glycine', false, 2), ('C', 'Proline', false, 3), ('D', 'Alanine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In food preservation methods, low temperature storage is grouped under _____', null, 'Chilling and freezing inhibit (slow or stop) microbial growth and enzyme activity rather than kill microbes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above', false, 1), ('B', 'Elimination', false, 2), ('C', 'Inhibition', true, 3), ('D', 'Inactivation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the optimum dry matter requirement for processing potato chips?', null, 'Chipping potatoes need about 20-24% dry matter (specific gravity above about 1.080) for yield, crispness and low oil uptake.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'In the range 20-24%', true, 1), ('B', 'In the range 24-28%', false, 2), ('C', 'None of the above', false, 3), ('D', 'In the range 18-20%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on enzymes.

a) What are enzymes? (1 mark)', 'a) Enzymes are biological catalysts, mostly proteins, that speed up specific chemical reactions in living cells (and in foods) under mild conditions without being used up; each acts on a particular substrate at its active site, and activity depends on temperature, pH and water activity.', null, '[{"point": "Enzymes: biological catalysts (mostly proteins) that speed up specific reactions without being used up", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2012-s1', 1, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on enzymes.

b) List the specific enzyme that is used to determine indices of food quality for the following food materials: (i) fruits and vegetables, (ii) milk, dairy products and ham, (iii) eggs. (3 marks)', 'b) Indicator enzymes: (i) Fruits and vegetables - peroxidase (also catalase), the most heat-stable enzyme, used to check that blanching is adequate (negative peroxidase test = enough heat). (ii) Milk and dairy products - alkaline phosphatase, destroyed by correct pasteurisation (phosphatase test); for ham, acid phosphatase activity is used as an index of the cooking temperature reached. (iii) Eggs - alpha-amylase, inactivated by proper pasteurisation of liquid whole egg (alpha-amylase test).', null, '[{"point": "(i) peroxidase (or catalase) - adequacy of blanching; (ii) alkaline phosphatase - milk pasteurisation (acid phosphatase - cooking of ham); (iii) alpha-amylase - pasteurisation of liquid egg", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2012-s1', 2, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on frying.

a) Define frying. (1 mark)', 'a) Frying is a unit operation in which food is cooked and partly dried by contact with hot edible oil (deep-fat frying by immersion, usually at about 150-190 °C); heat transfer evaporates water, forms a crisp crust, develops colour and flavour and the food absorbs some oil.', null, '[{"point": "Frying: cooking/ drying food by immersion in (or contact with) hot oil, usually 150-190 °C - heat transfer, water loss, crust formation and oil uptake", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2012-s2', 1, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on frying.

b) Explain why the frying temperature is limited to a maximum of 180 °C in the food laws of many countries. (3 marks)', 'b) Food laws limit frying temperature to about 175-180 °C because: (1) at higher temperatures oil deteriorates much faster - oxidation, polymerisation and hydrolysis produce total polar compounds, free fatty acids and polymers that are harmful and shorten oil life; (2) acrylamide (a probable human carcinogen) forms rapidly in starchy foods such as chips above about 170-175 °C; (3) acrolein and other toxic, irritating volatiles form as oil approaches its smoke point, with a fire risk; (4) the product becomes too dark, bitter and burnt outside while undercooked inside. Keeping the temperature lower protects consumers and saves oil.', null, '[{"point": "Above ~180 °C oil breaks down faster (oxidation, polymerisation, hydrolysis) - polar compounds, off-flavours, smoke/ fire risk; acrylamide formation in starchy foods rises sharply; harmful compounds (acrolein, trans fats, polymers) - so limits protect health and oil quality", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2012-s2', 2, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on drying.

a) List three factors that affect the performance of drying. (2 marks)', 'a) Factors affecting drying: (1) temperature of the drying air; (2) relative humidity of the air - drier air takes up more water; (3) air velocity over the product; also the surface area (size and thickness of the pieces), the composition and initial moisture of the food and the loading of the trays.', null, '[{"point": "Any three: air temperature, air humidity (RH), air velocity, surface area/ piece size and thickness, food composition/ initial moisture, loading density", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2012-s3', 1, null, null, (select id from public.specialisations where code = 'food-science'), null)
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
  values ('ME', 'short_answer', 'Answer the following on drying.

b) In general, high air temperature is not used for drying. Explain. (2 marks)', 'b) Very hot air is avoided because the surface dries too quickly and forms a hard, impermeable layer (case hardening) that traps moisture inside, so drying slows and the inside may spoil; high temperature also causes scorching and non-enzymatic browning, loss of heat-sensitive vitamins (vitamin C, thiamin), volatile flavours and colour, severe shrinkage and poor rehydration, and uses more energy. Moderate temperatures (often 50-70 °C) give a better product.', null, '[{"point": "High temperature causes case hardening (crust blocks moisture movement), scorching/ browning, loss of heat-sensitive nutrients (vitamin C), flavour and colour, shrinkage and poor rehydration, and wastes energy", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2012-s3', 2, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Outline the purpose of the Hazard Analysis and Critical Control Points (HACCP) system, which is required by any food manufacturer to develop before it opens for business.', 'HACCP is a systematic, science-based, preventive approach to food safety. Its purpose is to identify, evaluate and control the biological, chemical and physical hazards that are significant for the safety of the product at each step from raw materials to the consumer, by setting critical control points with critical limits, monitoring, corrective actions, verification and records (the seven Codex principles). It shifts control from testing finished products to preventing problems during processing. For the business it: ensures safe food and protects consumers'' health; meets legal and licensing requirements of the food authority and the demands of buyers and export markets; builds consumer confidence; reduces product losses, recalls and complaints; and gives documented evidence (due diligence) that the food was produced safely.', null, '[{"point": "Preventive food-safety system: identify, evaluate and control biological, chemical and physical hazards at critical control points instead of relying on end-product testing", "marks": 2}, {"point": "Purposes: safe food, legal/ regulatory and trade requirement, consumer confidence, fewer recalls and losses, documented records/ due diligence; based on the 7 principles", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
Cereals such as wheat and oats have a similar structure. They are made up of three main parts: the outer layer or husk (bran) containing fibre, the endosperm containing starch and the gluten-forming proteins, and the germ (embryo) containing fat, protein and vitamins. [The printed paper said the germ contains the protein gluten; corrected here.]

a) The starch from the cereal is a natural component in food preparation and processing. Identify two functional properties of starch and describe their roles in food preparation and processing. For each, name a food item that uses this functional property in its preparation and/or processing. Present the answer as a table with the columns: functional property of starch, description of role, food item. (10 + 10 = 20 marks) (20 marks)', 'Functional property 1 - Gelatinisation (thickening): when starch is heated in water (about 60-80 °C), the granules absorb water, swell and finally burst, amylose leaches out and the mixture becomes viscous and translucent; the starch thickens the liquid. Role: thickening of sauces, gravies, soups, custards and pie fillings, and setting the crumb of bread and cakes. Food item: white (roux) sauce, custard, gravy.
Functional property 2 - Gelation and retrogradation (setting): on cooling, the leached amylose molecules re-associate into a three-dimensional network that traps water and forms a gel that can be cut or moulded; on storage the molecules re-crystallise (retrogradation), which also causes bread staling and ''weeping'' (syneresis). Role: setting of puddings and fillings, giving structure to noodles. Food item: blancmange/cornflour pudding, lemon meringue pie filling.
(Other acceptable properties: dextrinisation - dry heat breaks starch into dextrins giving brown colour and flavour, e.g. toast and the crust of bread; binding/ absorbing - starch binds ingredients and absorbs moisture, e.g. burgers, sausages, coatings; anti-caking in icing sugar.)', null, '[{"point": "Property 1 named (e.g. gelatinisation/ thickening): starch granules absorb water on heating, swell and burst, amylose leaches out, viscosity rises - thickens sauces, soups, gravies, custards", "marks": 10}, {"point": "Property 2 named (e.g. gelation/ retrogradation, dextrinisation, or binding/ stabilising): on cooling amylose forms a gel (blancmange, noodles); dry heat breaks starch to dextrins - colour/ flavour (toast, crusts); with a correct food example each", "marks": 10}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2012-case1', 1, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
Cereals such as wheat and oats have a similar structure. They are made up of three main parts: the outer layer or husk (bran) containing fibre, the endosperm containing starch and the gluten-forming proteins, and the germ (embryo) containing fat, protein and vitamins. [The printed paper said the germ contains the protein gluten; corrected here.]

b) Gluten can play a very important role in many food products such as bread, pasta and pizza dough. Choose one of these food products and explain the role of gluten in this product. (10 marks)', 'Bread: When wheat flour is mixed with water, the proteins glutenin and gliadin hydrate and, by kneading, form gluten - a viscoelastic network (glutenin gives strength and elasticity, gliadin gives extensibility). Roles: (1) the network holds the dough together and gives it a stretchy, elastic consistency so it can be shaped; (2) it traps the carbon dioxide produced by yeast during fermentation and proofing, so the dough rises and gives a light, open crumb; (3) gluten stretches as the gas cells expand in the oven (oven spring) and then coagulates (sets) at about 70-80 °C together with gelatinised starch, fixing the loaf''s volume and crumb structure; (4) it gives bread its chewy texture. Strong (high-protein) flour is used for bread for this reason. (For pasta: gluten from durum semolina gives a firm, elastic dough that holds its shape, does not become sticky and stays ''al dente'' on cooking; for pizza dough: gluten lets the dough be stretched thin without tearing and gives a chewy crust.)', null, '[{"point": "Gluten formation: glutenin (elasticity) and gliadin (extensibility) hydrate and are kneaded into a viscoelastic network", "marks": 4}, {"point": "Role in the chosen product (bread): traps CO2 from yeast so dough rises, stretches without tearing, coagulates on baking (~70-80 °C) to set the crumb structure and volume; (pasta: firm, non-sticky texture, holds shape in cooking; pizza: stretchable base, chewiness)", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2012-case1', 2, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
Cereals such as wheat and oats have a similar structure. They are made up of three main parts: the outer layer or husk (bran) containing fibre, the endosperm containing starch and the gluten-forming proteins, and the germ (embryo) containing fat, protein and vitamins. [The printed paper said the germ contains the protein gluten; corrected here.]

c) Cereals undergo primary and secondary processing before they are used to manufacture ingredients and food products. Outline two reasons for the primary processing of cereals such as wheat or oats. (10 marks)', 'Primary processing changes the raw harvested grain into a usable ingredient (cleaning, conditioning, dehulling, milling, sieving; for oats also kilning and rolling). Reasons:
1. To make the grain edible and usable: the hard husk and bran are removed and the grain is ground into flour, semolina or rolled/flaked oats, which can be cooked and digested and used as ingredients (raw whole grains cannot be used for bread or porridge as such).
2. To make the product safe and give it a longer shelf life: cleaning removes stones, dirt, weed seeds, insects and damaged or mouldy grain; separating the oily germ (wheat) or heat-treating (kilning/stabilising) oats inactivates lipase enzymes so the flour or oats do not go rancid; drying to a safe moisture prevents mould growth.
(Also: to produce standard ingredients of consistent quality and different grades - white, wholemeal, bran, germ - for secondary processing, and to add value and allow fortification.)', null, '[{"point": "Reason 1: to make the grain edible/ usable - cleaning, removing husk/ bran and germ, milling into flour/ rolled oats (raw grain is indigestible/ hard)", "marks": 5}, {"point": "Reason 2: to improve safety, keeping quality and suitability - removes contaminants (stones, weed seeds, mycotoxin-damaged grain); removing germ/ fat and heat treating oats (kilning to inactivate lipase) prevents rancidity; gives standard ingredients for secondary processing", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2012-case1', 3, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
Cereals such as wheat and oats have a similar structure. They are made up of three main parts: the outer layer or husk (bran) containing fibre, the endosperm containing starch and the gluten-forming proteins, and the germ (embryo) containing fat, protein and vitamins. [The printed paper said the germ contains the protein gluten; corrected here.]

d) Secondary processing turns primary processed ingredients into other food products. List two benefits to the consumer or manufacturer of secondary processing of wheat or oats. (10 marks)', '1. Variety and convenience for the consumer: flour and oats are turned into many different ready-to-eat or quick-to-prepare products - bread, pasta, noodles, biscuits, cakes, breakfast cereals, muesli and oat bars - which save time, suit different tastes and meals and are more palatable than the raw ingredients.
2. Added value for the manufacturer: products sell at a much higher price than flour or oats, creating profit, jobs and new markets; processing and packaging also extend shelf life, reduce waste and make storage and transport easier.
(Also acceptable: improved nutrition - fortification with iron, folic acid and B vitamins, high-fibre or wholegrain products; improved safety and consistent quality through controlled processing.)', null, '[{"point": "Benefit 1 with explanation: variety of convenient, ready-to-eat products (bread, pasta, biscuits, breakfast cereals, oat bars) - saves time, more choice, more palatable", "marks": 5}, {"point": "Benefit 2 with explanation: added value and profit/ longer shelf life for manufacturer; or improved nutrition (fortification, fibre, wholegrain), safety and consistent quality for consumer", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2012-case1', 4, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
Pork (15% protein, 20% fat and 63% water) and back fat (15% water, 80% fat and 3% protein) are mixed to make 100 kg of a mixture containing 25% fat. [The printed paper gives the back fat protein as 30%, which makes its composition add up to 125%; 3% is used here, as in the standard textbook example.]

a) Draw a composition and material flow diagram for the mixing process. (15 marks)', 'Diagram (described): a rectangle labelled MIXER marks the system boundary. Two arrows enter it:
- Stream 1, PORK, P kg: protein 15%, fat 20%, water 63% (other 2%).
- Stream 2, BACK FAT, B kg: water 15%, fat 80%, protein 3% (other 2%).
One arrow leaves it:
- Stream 3, MIXTURE, 100 kg: fat 25%; protein x%, water y% (to be found).
Basis: 100 kg of mixture; steady state, no losses and no reaction, so mass in = mass out for the total and for each component.', null, '[{"point": "Box (mixer) with two inputs and one output, all streams labelled with mass", "marks": 5}, {"point": "Input 1: pork P kg - 15% protein, 20% fat, 63% water (2% other); input 2: back fat B kg - 15% water, 80% fat, 3% protein (2% other)", "marks": 6}, {"point": "Output: mixture 100 kg - 25% fat (protein, water unknown, to be calculated); basis and system boundary shown", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2012-case2', 1, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
Pork (15% protein, 20% fat and 63% water) and back fat (15% water, 80% fat and 3% protein) are mixed to make 100 kg of a mixture containing 25% fat. [The printed paper gives the back fat protein as 30%, which makes its composition add up to 125%; 3% is used here, as in the standard textbook example.]

b) Set up the equations representing (i) the total mass balance and (ii) the component mass balances for the system. (10 + 10 = 20 marks) (20 marks)', '(i) Total mass balance (in = out): P + B = 100 kg ... (1)
(ii) Component balances:
Fat: 0.20 P + 0.80 B = 0.25 x 100 = 25 kg ... (2)
Protein: 0.15 P + 0.03 B = protein in mixture (kg) ... (3)
Water: 0.63 P + 0.15 B = water in mixture (kg) ... (4)
Equations (1) and (2) are two equations with two unknowns, so they fix P and B; (3) and (4) then give the composition of the mixture.', null, '[{"point": "(i) Total mass balance: P + B = 100", "marks": 10}, {"point": "(ii) Component balances: fat 0.20P + 0.80B = 0.25 x 100 = 25; protein 0.15P + 0.03B = 100x; water 0.63P + 0.15B = 100y", "marks": 10}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2012-case2', 2, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
Pork (15% protein, 20% fat and 63% water) and back fat (15% water, 80% fat and 3% protein) are mixed to make 100 kg of a mixture containing 25% fat. [The printed paper gives the back fat protein as 30%, which makes its composition add up to 125%; 3% is used here, as in the standard textbook example.]

c) (i) Determine the quantity of pork and back fat required. (ii) Check the answer and state the protein and water content of the mixture. (10 + 5 = 15 marks) (15 marks)', '(i) From (1), P = 100 - B. Substituting in (2): 0.20(100 - B) + 0.80 B = 25, so 20 + 0.60 B = 25, B = 5/0.60 = 8.33 kg. Then P = 100 - 8.33 = 91.67 kg. Pork required = 91.67 kg; back fat required = 8.33 kg.
(ii) Check: fat = 0.20 x 91.67 + 0.80 x 8.33 = 18.33 + 6.67 = 25.0 kg (25%). Protein = 0.15 x 91.67 + 0.03 x 8.33 = 13.75 + 0.25 = 14.0 kg (14%). Water = 0.63 x 91.67 + 0.15 x 8.33 = 57.75 + 1.25 = 59.0 kg (59%). The remaining 2 kg (2%) is other matter (ash etc.), so the mixture adds up to 100 kg.', null, '[{"point": "(i) From P = 100 - B: 0.20(100 - B) + 0.80B = 25 -> 20 + 0.60B = 25 -> B = 8.33 kg back fat, P = 91.67 kg pork", "marks": 10}, {"point": "(ii) Check fat: 0.20 x 91.67 + 0.80 x 8.33 = 18.33 + 6.67 = 25 kg; protein 13.75 + 0.25 = 14.0 kg (14%), water 57.75 + 1.25 = 59.0 kg (59%)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Food Science & Technology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-foodsci2012-case2', 3, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In mixed storage, which of these vegetables is most likely to be damaged (yellowing) by ethylene from ripening apples?', null, 'Green vegetables such as broccoli are ethylene-sensitive and turn yellow; keep them away from ethylene-producing fruits.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ginger', false, 1), ('B', 'Dried beans', false, 2), ('C', 'Garlic', false, 3), ('D', 'Broccoli', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In starch granules, the crystalline regions are formed mainly by', null, 'Amylopectin side chains form double helices packed in crystalline lamellae; branch points lie in the amorphous lamellae.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'cellulose microfibrils', false, 1), ('B', 'double helices of the short outer chains of amylopectin', true, 2), ('C', 'amylose-lipid complexes only', false, 3), ('D', 'protein bodies', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choosing which of the identified market segments a food company will serve is called', null, 'Targeting is the selection of one or more segments to enter, after segmentation and before positioning.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'product differentiation', false, 1), ('B', 'market positioning', false, 2), ('C', 'market targeting', true, 3), ('D', 'market segmentation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which packaging property matters most for crisp fried snacks such as potato chips?', null, 'Chips go soft by gaining moisture and rancid by oxidation, so they need moisture and oxygen barriers and protection from light.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A good barrier to water vapour and oxygen (often with nitrogen flushing)', true, 1), ('B', 'High permeability to carbon dioxide', false, 2), ('C', 'Transparency to ultraviolet light', false, 3), ('D', 'High water-vapour permeability', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The two bacteria in a standard yoghurt starter culture are', null, 'Yoghurt is fermented by S. thermophilus together with L. delbrueckii subsp. bulgaricus.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lactococcus lactis and Penicillium roqueforti', false, 1), ('B', 'Saccharomyces cerevisiae and Acetobacter aceti', false, 2), ('C', 'Bacillus subtilis and Aspergillus oryzae', false, 3), ('D', 'Streptococcus thermophilus and Lactobacillus delbrueckii subsp. bulgaricus', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on rancidity of fats.

a) Define rancidity and distinguish hydrolytic from oxidative rancidity. (2 marks)', 'a) Rancidity is the deterioration of fats and oils that produces unpleasant odours and flavours. Hydrolytic rancidity is caused by water and lipase enzymes (or heat) splitting triglycerides into free fatty acids and glycerol; short-chain acids such as butyric acid in butter give a sharp, soapy or cheesy smell. Oxidative rancidity is the reaction of oxygen with unsaturated fatty acids through a free-radical chain reaction (initiation, propagation, termination), forming hydroperoxides that break down into aldehydes and ketones with ''cardboard'' or painty off-flavours; it is speeded by light, heat and metal ions.', null, '[{"point": "Rancidity: deterioration of fats/ oils giving unpleasant odour and flavour; hydrolytic - lipase/ water split triglycerides into free fatty acids (butyric acid in butter); oxidative - oxygen attacks unsaturated fatty acids by a free-radical chain reaction to give peroxides, aldehydes, ketones", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-foodsci2012-s5', 1, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'S5a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on rancidity of fats.

b) Give two ways to prevent oxidative rancidity in packaged fried snacks. (2 marks)', 'b) Prevention in fried snacks: add antioxidants (natural tocopherols or rosemary extract, or permitted BHA/BHT/TBHQ) to the frying oil; flush packs with nitrogen or use vacuum/oxygen absorbers; use opaque metallised films with low oxygen and light transmission; store cool; use fresh, stable oil and chelators such as citric acid to bind pro-oxidant metals.', null, '[{"point": "Any two: antioxidants (tocopherols, BHA/BHT, rosemary extract), oxygen exclusion (nitrogen flushing, vacuum, oxygen absorbers), barrier and light-proof packaging, cool storage, metal chelators (citric acid), fresh/ stable oil", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'food-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Food Science): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-foodsci2012-s5', 2, null, null, (select id from public.specialisations where code = 'food-science'), null)
  returning id
)
insert into me_q select 'S5b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S5b';
commit;

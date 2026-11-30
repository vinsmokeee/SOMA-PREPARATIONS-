-- ME Paper III (Technical, Water Engineering): BCSE 2022, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'water-engineering', 'Water Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'water-engineering') is null then raise exception 'unknown specialisation water-engineering'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When is World Water Day observed?', null, 'World Water Day (UN) is observed on 22 March every year.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Water Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2nd June', false, 1), ('B', '22nd May', false, 2), ('C', '22nd March', true, 3), ('D', '22nd September', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which source of water among the following is not a surface source?', null, 'A well draws groundwater; oceans, rivers and lakes are surface sources.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Water Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'well', true, 1), ('B', 'ocean', false, 2), ('C', 'river', false, 3), ('D', 'lake', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Generally, the weir is aligned at right angles to the direction of the main river current because', null, 'A weir at right angles to the main current has the shortest length, the best discharging capacity and is the most economical.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Water Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'it gives a better discharging capacity.', false, 1), ('B', 'All of the above', true, 2), ('C', 'it ensures less length of the weir.', false, 3), ('D', 'it is economical.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'pH value of water indicates its:', null, 'pH measures hydrogen-ion activity, so it shows whether water is acidic (below 7) or alkaline (above 7).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Water Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'alkalinity', false, 1), ('B', 'both (a) and (b)', true, 2), ('C', 'None of above', false, 3), ('D', 'acidity', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most ideal disinfectant used for drinking water throughout the world is_____________.', null, 'Chlorine is the most widely used disinfectant: cheap, effective and leaves a protective residual.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Water Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'chlorine', true, 1), ('B', 'nitrogen', false, 2), ('C', 'alum', false, 3), ('D', 'lime', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Disinfection efficiency of chlorine treatment', null, 'At higher pH, hypochlorous acid (HOCl) dissociates to the much weaker hypochlorite ion (OCl-), so disinfection efficiency falls.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Water Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'is unaffected by pH of water.', false, 1), ('B', 'is increased at higher pH of water.', false, 2), ('C', 'is highest when pH of water is 7.', false, 3), ('D', 'is decreased at higher pH of water.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What are the advantages of groundwater as a source of water supply over surface water?', 'Groundwater has several advantages over surface water as a source of supply. 1. Quality: water percolating through soil and rock is naturally filtered, so it is usually clear, free of suspended solids and largely free of pathogens; often only disinfection is needed, while surface water needs full treatment (coagulation, sedimentation, filtration and disinfection). 2. Reliability: aquifers store large volumes and respond slowly, so yields are less affected by dry seasons and droughts; there is little loss by evaporation and the source is not damaged by floods, landslides or sediment. 3. Constant temperature and quality through the year. 4. Location and cost: wells, springs and infiltration galleries can often be developed close to the users, reducing the cost of dams, intakes, long transmission mains and treatment plants, and needing little land. 5. Protection: being underground it is less exposed to direct contamination, accidental spills and algae. (Limitations: hardness, iron or arsenic, pumping costs and risk of over-abstraction.)', null, '[{"point": "Better quality: naturally filtered, usually free of turbidity and pathogens, little or no treatment (often only disinfection)", "marks": 2}, {"point": "Reliability: less affected by droughts, seasons, floods and evaporation; constant temperature", "marks": 1.5}, {"point": "Cost and location: can be tapped near the point of use, lower treatment, transmission and storage costs, little land needed; less exposed to pollution and sedimentation", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Water Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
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
  values ('ME', 'short_answer', 'Which factors should be considered while selecting a water supply source?', '1. Quantity: the source must yield enough water for the design population at the end of the design period, reliably in the lean (dry) season - measure flows of springs and streams in the dry months. 2. Quality: physical, chemical and bacteriological quality; the less treatment needed the better; check pollution risk from settlements, farms, mining or industry in the catchment. 3. Location and elevation: a source above the town allows a gravity supply (common in Bhutan) and avoids pumping; distance and terrain affect the length and cost of transmission mains. 4. Cost: capital, operation and maintenance and treatment costs. 5. Reliability and safety: protection from floods, landslides, glacial lake outburst floods, earthquakes and climate change; possibility of protecting the catchment. 6. Legal and social: water rights, existing users (irrigation, other villages), environmental flows, land acquisition and community acceptance. 7. Possibility of future expansion.', null, '[{"point": "Quantity: adequate and reliable yield for the design population and design period, including the dry season", "marks": 1.5}, {"point": "Quality: physical, chemical and bacteriological quality, treatment needed, risk of pollution in the catchment", "marks": 1.5}, {"point": "Location/ elevation (gravity supply possible, distance), cost of development, operation and treatment, water rights/ other users and environmental flow, protection of catchment, climate and disaster risk (floods, landslides, GLOF), community acceptance", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Water Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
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
  values ('ME', 'short_answer', 'What are the factors governing the design period of a water supply system?', 'The design period is the number of years for which a water supply system or component is designed to meet demand (typically about 30 years for the scheme, 15 years for pumps and treatment units). It is governed by: 1. The useful life of the structures and equipment - long-life items such as dams and large mains get longer periods than pumps. 2. Ease and cost of extension - components that are difficult or costly to enlarge later (intakes, tunnels, large mains) are designed for longer periods; units that can be added in phases (pumps, filters) for shorter ones. 3. Rate of population growth and of demand - fast-growing towns need shorter periods or phased construction. 4. Interest rate and availability of funds - at high interest rates it is cheaper to build for a shorter period and expand later. 5. Efficiency in the early years - an over-sized system may operate poorly (low velocities, long detention, water quality problems). 6. Expected changes such as new industries, urbanisation, tourism and technology.', null, '[{"point": "Design period definition: number of years ahead the system/ component is designed to serve", "marks": 1}, {"point": "Useful life of components and structures (pipes, pumps, reservoirs)", "marks": 1}, {"point": "Ease and cost of extension/ phasing; rate of population growth and demand", "marks": 1.5}, {"point": "Interest rate/ funds available (cost of borrowing), performance in early years under capacity, anticipated changes (industry, urbanisation, technology)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Water Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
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
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

Formulae given: Q = v x A; average daily demand = P x q (lpcd); maximum daily demand = 1.8 x P x q (lpcd); maximum hourly demand of the maximum day = 1.5 x maximum daily demand (P = population, q = per capita water demand); principle of continuity of flow, Q1 = Q2.

1. The annual average amount of water used for different activities in a household of 4 people is listed below (activity - frequency of activity - water consumption per activity in litres):
Toilet flushing - 5 times per person per day - 6
Bath - 0.3 times per person per day - 80
Shower - 1.5 times per person per day - 30
Dish washing - 3 times per household per day - 20
Cloth washing - 4 times per household per week - 60
Other outdoor use - 50 times per household per year - 50
Calculate the average per capita domestic water demand. (10 marks)', 'Per person per day: toilet flushing 5 x 6 = 30 L; bath 0.3 x 80 = 24 L; shower 1.5 x 30 = 45 L; subtotal 99 L. Household uses, converted to per person per day (4 people): dish washing 3 x 20 = 60 L/household/day = 15 L; cloth washing 4 x 60 = 240 L/household/week = 240/7 = 34.3 L/household/day = 8.57 L; other outdoor use 50 x 50 = 2500 L/household/year = 2500/365 = 6.85 L/household/day = 1.71 L. Average per capita domestic demand = 99 + 15 + 8.57 + 1.71 ≈ 124.3 L per capita per day (about 497 L per household per day).', null, '[{"point": "Personal uses per person per day: toilet 5 x 6 = 30 L, bath 0.3 x 80 = 24 L, shower 1.5 x 30 = 45 L (= 99 L)", "marks": 4}, {"point": "Household uses converted to per person per day: dish washing 3 x 20/4 = 15 L; cloth washing 4 x 60/7/4 = 8.57 L; outdoor 50 x 50/365/4 = 1.71 L", "marks": 4.5}, {"point": "Total ≈ 124.3 L per capita per day (household ≈ 497 L/day)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Water Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-water2022-case1', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

Formulae given: Q = v x A; average daily demand = P x q (lpcd); maximum daily demand = 1.8 x P x q (lpcd); maximum hourly demand of the maximum day = 1.5 x maximum daily demand (P = population, q = per capita water demand); principle of continuity of flow, Q1 = Q2.

3. A water treatment plant supplies 15 million m³ of water per year to a city with a population of 300,000. The domestic demand is estimated to be 65% of the total water demand. Calculate:
(i) the per capita total water demand
(ii) the per capita domestic water demand. (10 marks)', 'Average daily supply = 15,000,000 m³ / 365 days = 41,096 m³/day = 41,096,000 L/day. (i) Per capita total water demand = 41,096,000 / 300,000 ≈ 137 L per capita per day (lpcd). (ii) Per capita domestic water demand = 0.65 x 137 ≈ 89 lpcd. The remaining 35% (about 48 lpcd) covers commercial, institutional, industrial and public uses and losses.', null, '[{"point": "Daily supply = 15,000,000/365 = 41,096 m³/day", "marks": 3}, {"point": "(i) Per capita total demand = 41,096 x 1000/300,000 ≈ 137 lpcd", "marks": 4}, {"point": "(ii) Domestic = 0.65 x 137 ≈ 89 lpcd", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Water Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-water2022-case2', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

Formulae given: Q = v x A; average daily demand = P x q (lpcd); maximum daily demand = 1.8 x P x q (lpcd); maximum hourly demand of the maximum day = 1.5 x maximum daily demand (P = population, q = per capita water demand); principle of continuity of flow, Q1 = Q2.

4. Determine the required diameter (d) of a pipe that will carry a discharge of 50 ML/d of water at a velocity of 3 m/s. (10 marks)', 'Q = 50 ML/d = 50 x 10⁶ L/d = 50,000 m³/d; Q = 50,000 / 86,400 = 0.5787 m³/s. From Q = v x A: A = Q/v = 0.5787 / 3 = 0.1929 m². A = πd²/4, so d = √(4 x 0.1929/π) = √0.2456 = 0.496 m. A pipe of about 0.50 m (500 mm) diameter is required (a velocity of 3 m/s is high for a water main; at about 1-1.5 m/s a larger pipe would be chosen).', null, '[{"point": "Q = 50 ML/d = 50,000 m³/d = 50,000/86,400 = 0.579 m³/s", "marks": 3.5}, {"point": "A = Q/v = 0.579/3 = 0.193 m²", "marks": 3}, {"point": "d = √(4A/π) ≈ 0.496 m, i.e. about 500 mm", "marks": 3.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): BCSE 2022, batch 1", "source": {"title": "BCSE 2022 Main Examination, Technical Paper III, Water Engineering", "year": 2022, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-water2022-case3', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'C3Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2022 from me_q where key = 'C3Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C3Q1';
commit;

-- ME Paper III (Technical, Agriculture Engineering): new questions, batch 2: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'agriculture-engineering', 'Agriculture Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'agriculture-engineering') is null then raise exception 'unknown specialisation agriculture-engineering'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on irrigation scheduling.

a) Define field capacity and permanent wilting point. (2 marks)', 'a) Field capacity is the water content a well-drained soil holds against gravity, reached about two to three days after a heavy wetting. Permanent wilting point is the water content at which the soil holds water so tightly that plants cannot extract it and wilt permanently.', null, '[{"point": "Field capacity: water held in soil after free drainage (about 2-3 days); wilting point: moisture at which plants cannot recover (1 mark each)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns1', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS1a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on irrigation scheduling.

b) A soil has field capacity 28 % and wilting point 14 % (dry-weight basis), bulk density 1.35 g/cm3 and root zone depth 0.6 m. Irrigation is given when 50 % of the available water is used. Find the net depth of irrigation, and the irrigation interval if the crop uses 5.4 mm/day. (3 marks)', 'b) Available water in the root zone = (FC - PWP) x bulk density (relative to water) x depth = 0.14 x 1.35 x 600 mm = 113.4 mm. Irrigation at 50 % depletion gives a net depth of 0.5 x 113.4 = 56.7 mm. Interval = 56.7/5.4 = 10.5 days, so irrigate about every 10 days.', null, '[{"point": "Available water = 0.14 x 1.35 x 600 = 113.4 mm; net irrigation depth at 50 % = 56.7 mm", "marks": 2}, {"point": "Interval = 56.7/5.4 = 10.5, so about 10 days", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns1', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS1b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Compare drip and sprinkler irrigation.

a) Give three advantages of drip irrigation. (1.5 marks)', 'a) Drip irrigation gives water drop by drop to the root zone, so evaporation and deep percolation are small and efficiency can reach 85-90 %; it saves labour, allows fertiliser to be given with the water (fertigation) and keeps the area between plants dry, so fewer weeds.', null, '[{"point": "Any three: high water-use efficiency, saves water and labour, fertigation, less weed growth, works on slopes/uneven land (0.5 mark each)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns2', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS2a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Compare drip and sprinkler irrigation.

b) Give two limitations of drip irrigation. (1 mark)', 'b) The initial cost of pipes, emitters and filters is high, and emitters clog if water is not filtered and the system is not flushed, so regular maintenance is needed.', null, '[{"point": "Any two: high initial cost, clogging of emitters, need for filtration and skilled maintenance, rodent/UV damage to tubes (0.5 mark each)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns2', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS2b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Compare drip and sprinkler irrigation.

c) State two conditions where a sprinkler system is preferred to surface irrigation. (1.5 marks)', 'c) Sprinklers are preferred on undulating or steep land that would need costly levelling for surface irrigation, and on light, highly permeable soils where surface water would sink before reaching the end of the field; they also suit places where water is scarce.', null, '[{"point": "Any two: undulating or steep land, light sandy soils with high infiltration, shortage of water, need to avoid land levelling (0.75 mark each)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns2', 3, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS2c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Compare drip and sprinkler irrigation.

d) Name the part of a drip system that protects the emitters from blockage. (1 mark)', 'd) The filter (screen, disc or media filter) at the head of the system.', null, '[{"point": "Filter (screen, disc or sand/media filter) (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns2', 4, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS2d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS2d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A trapezoidal unlined channel has bottom width 1.0 m, side slopes 1:1 (horizontal : vertical), flow depth 0.6 m, bed slope 1 in 1000 and Manning''s n = 0.025. Using Manning''s equation V = (1/n) R^(2/3) S^(1/2), find (a) the hydraulic radius, (b) the velocity and (c) the discharge. (5 marks)', 'Area A = (b + zy) y = (1.0 + 1 x 0.6) x 0.6 = 0.96 m2. Wetted perimeter P = b + 2y sqrt(1 + z2) = 1.0 + 2 x 0.6 x 1.414 = 2.697 m. Hydraulic radius R = A/P = 0.96/2.697 = 0.356 m. Velocity V = (1/0.025) x 0.356^(2/3) x sqrt(0.001) = 40 x 0.5023 x 0.03162 = 0.635 m/s. Discharge Q = A V = 0.96 x 0.635 = 0.61 m3/s.', null, '[{"point": "Area A = (1.0 + 0.6) x 0.6 = 0.96 m2", "marks": 1}, {"point": "Wetted perimeter P = 1.0 + 2 x 0.6 x sqrt(2) = 2.697 m; R = A/P = 0.356 m", "marks": 1.5}, {"point": "V = (1/0.025) x 0.356^(2/3) x 0.001^(1/2) = 0.635 m/s", "marks": 1.5}, {"point": "Q = A V = 0.610 m3/s (about 610 L/s)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'NS3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'NS3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A pump lifts 12 litres per second against a total head of 30 m. The pump efficiency is 65 % and the motor efficiency is 90 %. Calculate (a) the water (hydraulic) power, (b) the shaft power required and (c) the electrical input power. (5 marks)', 'Q = 12 L/s = 0.012 m3/s. (a) Water power = 1000 x 9.81 x 0.012 x 30 = 3,532 W = 3.53 kW. (b) Shaft power = water power / pump efficiency = 3.53/0.65 = 5.43 kW. (c) Electrical input = shaft power / motor efficiency = 5.43/0.90 = 6.04 kW.', null, '[{"point": "Water power = rho g Q H = 1000 x 9.81 x 0.012 x 30 = 3.53 kW", "marks": 2}, {"point": "Shaft power = 3.53/0.65 = 5.43 kW", "marks": 1.5}, {"point": "Electrical input = 5.43/0.90 = 6.04 kW", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'NS4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'NS4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Crop water requirement.

a) Write the relation between crop evapotranspiration (ETc), reference evapotranspiration (ETo) and crop coefficient (Kc). (1 mark)', 'a) ETc = Kc x ETo, where Kc depends on the crop and its growth stage.', null, '[{"point": "ETc = Kc x ETo", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns5', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS5a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Crop water requirement.

b) For ETo = 4.8 mm/day and Kc = 1.15, find ETc. (1 mark)', 'b) ETc = 1.15 x 4.8 = 5.52 mm/day.', null, '[{"point": "ETc = 1.15 x 4.8 = 5.52 mm/day", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns5', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS5b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS5b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Crop water requirement.

c) For 2 ha of this crop and an overall irrigation efficiency of 70 %, find the volume of water to be applied per day (1 mm over 1 ha = 10 m3). (3 marks)', 'c) Net volume for 2 ha = 5.52 mm x 10 m3/(ha mm) x 2 ha = 110.4 m3/day. Because only 70 % of the water applied reaches the crop, the volume to be applied = 110.4/0.70 = 157.7 m3/day.', null, '[{"point": "Net volume = 5.52 x 10 x 2 = 110.4 m3/day", "marks": 1.5}, {"point": "Gross = 110.4/0.70 = 157.7 m3/day", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns5', 3, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS5c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS5c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS5c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS5c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The Universal Soil Loss Equation is A = R K L S C P.

a) State what each of the six symbols stands for. (3 marks)', 'a) A is the computed average annual soil loss (t/ha/year); R the rainfall erosivity factor; K the soil erodibility factor; L and S (often combined as LS) the slope length and slope steepness factors; C the cover and crop management factor; P the support (conservation) practice factor, such as contouring or terracing.', null, '[{"point": "A = average annual soil loss; R rainfall erosivity; K soil erodibility; LS slope length and steepness; C cover and management; P conservation practice (3 marks for all, 0.5 each)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns6', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS6a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS6a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS6a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS6a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The Universal Soil Loss Equation is A = R K L S C P.

b) For R = 350, K = 0.3, LS = 1.2, C = 0.2 and P = 0.5, calculate A (t/ha/year). (1 mark)', 'b) A = 350 x 0.3 x 1.2 x 0.2 x 0.5 = 12.6 t/ha/year.', null, '[{"point": "A = 350 x 0.3 x 1.2 x 0.2 x 0.5 = 12.6 t/ha/year", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns6', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS6b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS6b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The Universal Soil Loss Equation is A = R K L S C P.

c) What is the new A if good ground cover reduces C to 0.05? (1 mark)', 'c) With C = 0.05: A = 350 x 0.3 x 1.2 x 0.05 x 0.5 = 3.15 t/ha/year, a four-fold reduction, showing the value of keeping the ground covered.', null, '[{"point": "A = 350 x 0.3 x 1.2 x 0.05 x 0.5 = 3.15 t/ha/year", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns6', 3, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS6c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS6c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Terracing of hill slopes.

a) Name three types of terraces used on sloping farmland. (1.5 marks)', 'a) Bench terraces (level steps cut into the slope), contour bunds or ridge terraces (earth embankments along the contour), hillside terraces, graded channel terraces for high rainfall and individual basin terraces for orchard trees.', null, '[{"point": "Any three: bench terrace, contour bund/ ridge terrace, hillside (narrow-based) terrace, graded/ channel terrace, orchard (individual basin) terrace (0.5 mark each)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns7', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS7a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS7a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS7a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Terracing of hill slopes.

b) Why are terraces useful on steep land? (2 marks)', 'b) A terrace breaks one long slope into short level or gently sloping steps, so runoff is slowed, more water enters the soil, soil loss falls sharply and the land can be ploughed, irrigated and cropped safely.', null, '[{"point": "Reduce slope length and runoff velocity, cut soil erosion, increase infiltration, allow cultivation and irrigation of steep land (2 points, 1 mark each)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns7', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS7b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS7b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS7b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS7b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Terracing of hill slopes.

c) On a 30 % slope, find the horizontal distance between terraces whose vertical interval is 1.5 m. (1.5 marks)', 'c) A 30 % slope drops 0.30 m per 1 m horizontal. Horizontal interval = vertical interval / slope = 1.5/0.30 = 5 m.', null, '[{"point": "Slope 30 % = 0.30; HI = VI / slope = 1.5/0.30 = 5 m", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns7', 3, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS7c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS7c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS7c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The readings of a level (in metres) on a line of levels are: back sight on a bench mark (RL 250.000) 1.520; intermediate sights 1.865 and 2.340; fore sight on a change point 0.985; back sight at the change point 1.760; last fore sight 1.210. Using the height-of-instrument method, find the reduced level of each point and apply the arithmetic check. (5 marks)', 'First setting: HI = 250.000 + 1.520 = 251.520 m. Intermediate points: 251.520 - 1.865 = 249.655 m and 251.520 - 2.340 = 249.180 m. Change point: 251.520 - 0.985 = 250.535 m. Second setting: HI = 250.535 + 1.760 = 252.295 m. Last point: 252.295 - 1.210 = 251.085 m.
Check: sum of back sights = 1.520 + 1.760 = 3.280; sum of fore sights = 0.985 + 1.210 = 2.195; difference = +1.085 m. Last RL - first RL = 251.085 - 250.000 = 1.085 m, so the working is correct.', null, '[{"point": "HI at first setting = 250.000 + 1.520 = 251.520 m", "marks": 1}, {"point": "RL of intermediate points: 251.520 - 1.865 = 249.655 m; 251.520 - 2.340 = 249.180 m", "marks": 1.5}, {"point": "RL of change point = 251.520 - 0.985 = 250.535; new HI = 250.535 + 1.760 = 252.295", "marks": 1}, {"point": "RL of last point = 252.295 - 1.210 = 251.085 m", "marks": 0.5}, {"point": "Check: sum BS 3.280 - sum FS 2.195 = +1.085 = 251.085 - 250.000", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS8', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'NS8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'NS8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Offsets measured at 5 m intervals from a survey line to the boundary of an irregular field are 0, 2.4, 3.1, 3.6, 2.8, 1.9 and 0 m. Find the area between the line and the boundary by (a) the trapezoidal rule and (b) Simpson''s rule. (5 marks)', 'a) Trapezoidal rule: area = d x [(O1 + On)/2 + O2 + ... + O(n-1)] = 5 x [0 + 2.4 + 3.1 + 3.6 + 2.8 + 1.9] = 5 x 13.8 = 69.0 m2.
b) Simpson''s rule (valid because there are 6, an even number of, intervals): area = (d/3) x [first + last + 4 x (sum of odd ordinates) + 2 x (sum of even ordinates)] = (5/3) x [0 + 0 + 4 x (2.4 + 3.6 + 1.9) + 2 x (3.1 + 2.8)] = (5/3) x [31.6 + 11.8] = 72.3 m2. Simpson''s rule is usually more accurate for curved boundaries.', null, '[{"point": "Trapezoidal rule formula: area = d [ (first + last)/2 + sum of the others ]", "marks": 1}, {"point": "a) 5 x (2.4 + 3.1 + 3.6 + 2.8 + 1.9) = 69.0 m2", "marks": 1.5}, {"point": "Simpson''s rule needs an even number of intervals (6 here): (d/3)[first + last + 4(odd) + 2(even)]", "marks": 1}, {"point": "b) (5/3)[0 + 0 + 4(2.4 + 3.6 + 1.9) + 2(3.1 + 2.8)] = 72.3 m2", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS9', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'NS9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS9';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'NS9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A farmer wants a cylindrical bin to store 5 tonnes of paddy of bulk density 580 kg/m3, leaving 10 % extra volume as head space.

a) Calculate the volume of the bin. (2 marks)', 'a) Volume of grain = mass/bulk density = 5000/580 = 8.62 m3. Adding 10 % head space: 8.62 x 1.10 = 9.48 m3.', null, '[{"point": "Grain volume = 5000/580 = 8.62 m3; with 10 % head space = 9.48 m3", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns10', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS10a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS10a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS10a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS10a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A farmer wants a cylindrical bin to store 5 tonnes of paddy of bulk density 580 kg/m3, leaving 10 % extra volume as head space.

b) For an inside diameter of 2 m, find the height of the bin. (1.5 marks)', 'b) Cross-section = pi x 1^2 = 3.14 m2, so height = 9.48/3.14 = 3.02 m, about 3 m.', null, '[{"point": "Height = 9.48/(pi x 1^2) = 3.02 m", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns10', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS10b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS10b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS10b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A farmer wants a cylindrical bin to store 5 tonnes of paddy of bulk density 580 kg/m3, leaving 10 % extra volume as head space.

c) State two precautions for safe storage of paddy in the bin. (1.5 marks)', 'c) Dry the paddy to a safe moisture level (about 12-14 %) before filling; keep the bin clean, dry and sealed against rats, birds and insects, with a raised floor and a leak-free roof; inspect regularly for heating, insects and mould.', null, '[{"point": "Any two: dry grain to safe moisture (about 12-14 %) before storage, clean bin, rat/insect proofing, keep dry floor and roof, regular inspection (0.75 mark each)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns10', 3, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS10c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS10c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS10c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A floor slab of 4 m x 3 m x 0.10 m is to be made of 1:2:4 cement concrete. Taking the dry volume as 1.54 times the wet volume and the density of cement as 1,440 kg/m3, find (a) the wet and dry volume of concrete, (b) the quantity of cement in kg and in 50 kg bags, and (c) the volume of sand and of coarse aggregate. (5 marks)', 'a) Wet volume = 4 x 3 x 0.10 = 1.2 m3. Dry volume = 1.54 x 1.2 = 1.848 m3.
b) Sum of ratio = 1 + 2 + 4 = 7. Cement volume = 1.848/7 = 0.264 m3; mass = 0.264 x 1440 = 380 kg = 7.6 bags, so 8 bags of 50 kg are ordered.
c) Sand = 2/7 x 1.848 = 0.528 m3. Coarse aggregate = 4/7 x 1.848 = 1.056 m3.', null, '[{"point": "a) Wet volume = 4 x 3 x 0.1 = 1.2 m3; dry = 1.2 x 1.54 = 1.848 m3", "marks": 1.5}, {"point": "b) Cement = 1.848/7 = 0.264 m3 = 380 kg = about 7.6, so 8 bags", "marks": 1.5}, {"point": "c) Sand = 2 x 0.264 = 0.528 m3", "marks": 1}, {"point": "c) Aggregate = 4 x 0.264 = 1.056 m3", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS11', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'NS11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS11';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'NS11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'One tonne (1,000 kg) of paddy at 22 % moisture content (wet basis) is dried to 14 % (wet basis).

a) Convert 22 % and 14 % wet basis to dry basis. (2 marks)', 'a) Moisture content on dry basis = wet-basis fraction/(1 - wet-basis fraction): 0.22/0.78 = 28.2 % and 0.14/0.86 = 16.3 %.', null, '[{"point": "Dry basis = wb/(1 - wb): 22/78 = 28.2 %; 14/86 = 16.3 %", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns12', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS12a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS12a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS12a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS12a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'One tonne (1,000 kg) of paddy at 22 % moisture content (wet basis) is dried to 14 % (wet basis).

b) Find the mass of water removed. (3 marks)', 'b) Dry matter in 1,000 kg = 0.78 x 1000 = 780 kg, which does not change. Final mass at 14 % wet basis = 780/0.86 = 907.0 kg. Water removed = 1000 - 907.0 = 93.0 kg.', null, '[{"point": "Dry matter = 1000 x 0.78 = 780 kg", "marks": 1}, {"point": "Final mass = 780/0.86 = 907.0 kg", "marks": 1}, {"point": "Water removed = 1000 - 907.0 = 93.0 kg", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns12', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS12b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS12b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS12b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS12b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In a trial, 500 kg of paddy gave 340 kg of milled rice (of which 255 kg were whole kernels), 100 kg of husk and the rest as bran and loss.

a) Find the milling percentage (milling out-turn). (1.5 marks)', 'a) Milling percentage = 340/500 x 100 = 68 %.', null, '[{"point": "Milling % = 340/500 = 68 %", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns13', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS13a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS13a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS13a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In a trial, 500 kg of paddy gave 340 kg of milled rice (of which 255 kg were whole kernels), 100 kg of husk and the rest as bran and loss.

b) Find the head rice yield and the percentage of broken rice in the milled rice. (2 marks)', 'b) Head rice yield = 255/500 = 51 % of the paddy. Broken rice = 340 - 255 = 85 kg, which is 85/340 = 25 % of the milled rice.', null, '[{"point": "Head rice = 255/500 = 51 %", "marks": 1}, {"point": "Broken = 85 kg = 25 % of milled rice", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns13', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS13b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS13b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS13b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS13b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In a trial, 500 kg of paddy gave 340 kg of milled rice (of which 255 kg were whole kernels), 100 kg of husk and the rest as bran and loss.

c) What is the main use of rice husk as energy? (1.5 marks)', 'c) Husk (20 % of the paddy here) has a good heating value and is burnt as fuel for parboiling boilers and dryers, used in gasifiers to make gas for engines, or pressed into briquettes.', null, '[{"point": "Fuel for boilers/ dryers/ gasifiers; briquettes (explained)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns13', 3, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS13c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS13c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS13c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A solar water heater is to heat 100 litres of water from 15 degC to 55 degC every day. Take the specific heat of water as 4.186 kJ/kg K, 1 litre = 1 kg, the daily solar radiation as 18 MJ/m2 and the collector efficiency as 50 %. Find (a) the heat needed and (b) the collector area. (c) Name two parts of a flat-plate collector. (5 marks)', 'a) Heat needed = m c dT = 100 x 4.186 x (55 - 15) = 16,744 kJ = 16.74 MJ per day.
b) Useful energy collected per square metre = 0.50 x 18 = 9 MJ/day, so area = 16.74/9 = 1.86 m2 (about 2 m2).
c) Parts of a flat-plate collector: the dark absorber plate with water tubes (risers and headers), a transparent glass cover, insulation behind the plate and a weatherproof casing.', null, '[{"point": "a) Q = 100 x 4.186 x 40 = 16,744 kJ = 16.7 MJ", "marks": 2}, {"point": "b) Useful heat per m2 = 18 x 0.5 = 9 MJ; area = 16.74/9 = 1.86 m2", "marks": 2}, {"point": "c) Any two: absorber plate, transparent cover glass, insulation, casing, riser tubes/ header (0.5 mark each)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS14', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'NS14';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS14';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'NS14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A family has 4 cattle, each giving 10 kg of fresh dung per day. Biogas yield is 0.04 m3 per kg of dung.

a) Calculate the daily biogas production. (1 mark)', 'a) Dung = 4 x 10 = 40 kg/day; biogas = 40 x 0.04 = 1.6 m3/day.', null, '[{"point": "40 kg x 0.04 = 1.6 m3 per day", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns15', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS15a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS15a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A family has 4 cattle, each giving 10 kg of fresh dung per day. Biogas yield is 0.04 m3 per kg of dung.

b) The dung is mixed with an equal mass of water. Find the daily slurry and the digester volume for a retention time of 40 days. (2 marks)', 'b) Slurry = 40 kg dung + 40 kg water = 80 kg, about 80 litres per day. Digester volume = daily slurry x retention time = 80 x 40 = 3,200 litres = 3.2 m3 (the gas holder space is extra).', null, '[{"point": "Slurry = 40 + 40 = 80 kg (about 80 L)/day; volume = 80 x 40 = 3,200 L = 3.2 m3", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns15', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS15b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS15b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS15b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS15b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A family has 4 cattle, each giving 10 kg of fresh dung per day. Biogas yield is 0.04 m3 per kg of dung.

c) State two benefits of a biogas plant to a farm family. (2 marks)', 'c) Clean fuel for cooking and lighting in place of firewood, so less smoke and less work for women; the digested slurry is an excellent organic manure; dung is handled hygienically and less methane escapes.', null, '[{"point": "Any two: clean cooking fuel, saves firewood/ reduces smoke, nutrient-rich slurry manure, better sanitation, less methane release (1 mark each)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns15', 3, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS15c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS15c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS15c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS15c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A hydraulic ram receives 60 litres/min of water from a source with a fall of 3 m and delivers 6 litres/min to a height of 18 m.

a) Describe the working of a hydraulic ram in a few sentences. (2.5 marks)', 'a) Water runs down the drive pipe from the source and gathers speed until it shuts the waste valve. The sudden stop causes a pressure surge (water hammer) that opens the delivery valve and pushes a small quantity of water into the air chamber and up the delivery pipe. When the surge dies the delivery valve closes, the waste valve opens again and the cycle repeats many times a minute. No fuel or electricity is needed.', null, '[{"point": "Water flows down the drive pipe and closes the waste valve suddenly; pressure surge (water hammer) lifts the delivery valve and forces some water to the air chamber and delivery pipe; valve falls, cycle repeats; no external power", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns16', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS16a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS16a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS16a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS16a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A hydraulic ram receives 60 litres/min of water from a source with a fall of 3 m and delivers 6 litres/min to a height of 18 m.

b) Find its efficiency using D''Aubuisson''s formula, efficiency = (q x h)/(Q x H), where Q is the total supply, q the delivered flow, H the supply fall and h the delivery head. (2.5 marks)', 'b) Efficiency = (q h)/(Q H) = (6 x 18)/(60 x 3) = 108/180 = 0.60, i.e. 60 %. The waste water is 60 - 6 = 54 litres/min.', null, '[{"point": "Efficiency = (6 x 18)/(60 x 3) = 108/180 = 0.60 = 60 %", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns16', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS16b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS16b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS16b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS16b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Calibrating a knapsack sprayer: the nozzle discharge is 0.9 litre/min, the swath is 1.5 m and the operator walks at 3 km/h.

a) Find the volume of spray liquid applied per hectare. (2 marks)', 'a) Walking speed = 3000/60 = 50 m/min. Area sprayed per minute = 1.5 x 50 = 75 m2. Application rate = 0.9 L/min x 10,000 m2 / 75 m2 = 120 L/ha.', null, '[{"point": "Speed = 50 m/min; area per minute = 1.5 x 50 = 75 m2; volume = 0.9 x 10,000/75 = 120 L/ha", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns17', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS17a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS17a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS17a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS17a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Calibrating a knapsack sprayer: the nozzle discharge is 0.9 litre/min, the swath is 1.5 m and the operator walks at 3 km/h.

b) How much area does one 15 litre tank cover? (1 mark)', 'b) One tank covers 15/120 = 0.125 ha (1,250 m2).', null, '[{"point": "15/120 = 0.125 ha", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns17', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS17b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS17b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Calibrating a knapsack sprayer: the nozzle discharge is 0.9 litre/min, the swath is 1.5 m and the operator walks at 3 km/h.

c) If the recommended dose is 2 mL of pesticide per litre of spray, find the pesticide needed per tank and per hectare. (2 marks)', 'c) At 2 mL per litre, one tank needs 15 x 2 = 30 mL of pesticide; one hectare needs 120 x 2 = 240 mL.', null, '[{"point": "Per tank 15 x 2 = 30 mL; per hectare 120 x 2 = 240 mL", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns17', 3, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS17c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS17c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS17c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS17c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In a test on a paddy thresher, 100 kg of crop was fed, containing 40 kg of grain. The grain collected from the main outlet was 38.4 kg; 1.6 kg of grain stayed in the straw unthreshed. A 50 kg sample from the grain outlet contained 48.5 kg of clean grain and 1.5 kg of chaff and impurities.

a) Define threshing efficiency and cleaning efficiency. (2 marks)', 'a) Threshing efficiency is the percentage of the total grain in the fed crop that is separated from the panicles. Cleaning efficiency is the percentage by mass of clean grain in the sample taken from the grain outlet.', null, '[{"point": "Threshing efficiency = threshed grain/ total grain x 100; cleaning efficiency = clean grain in sample/ sample mass x 100", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns18', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS18a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS18a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS18a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS18a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In a test on a paddy thresher, 100 kg of crop was fed, containing 40 kg of grain. The grain collected from the main outlet was 38.4 kg; 1.6 kg of grain stayed in the straw unthreshed. A 50 kg sample from the grain outlet contained 48.5 kg of clean grain and 1.5 kg of chaff and impurities.

b) Calculate both. (3 marks)', 'b) Threshing efficiency = 38.4/(38.4 + 1.6) x 100 = 96 %. Cleaning efficiency = 48.5/50 x 100 = 97 %.', null, '[{"point": "Threshing efficiency = 38.4/40 = 96 %", "marks": 1.5}, {"point": "Cleaning efficiency = 48.5/50 = 97 %", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns18', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS18b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS18b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS18b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS18b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Tractor hitching and power take-off.

a) What is the purpose of a three-point linkage? (1.5 marks)', 'a) The three-point linkage joins an implement to the tractor at three points (two lower links and one top link). It allows the implement to be lifted, lowered and levelled hydraulically, keeps it steady and shifts some of its weight to the rear wheels, which improves traction.', null, '[{"point": "Attaches implements to the tractor at three points (two lower links, one top link), lifts/lowers, transfers weight to rear wheels for traction (1.5 marks)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns19', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS19a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS19a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS19a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Tractor hitching and power take-off.

b) Why is a hydraulic draft control fitted? (1.5 marks)', 'b) Draft control senses the pull (through the top link or lower links) and the hydraulic system raises or lowers the implement slightly when the soil gets harder or softer, so the draft and engine load stay nearly constant and the working depth is kept even without overloading the tractor.', null, '[{"point": "Automatically raises/lowers the implement to keep draft nearly constant when soil resistance changes, protecting the engine and evening the depth (1.5 marks)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns19', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS19b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS19b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS19b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Tractor hitching and power take-off.

c) Name the two common standard speeds of the PTO shaft and state one use of the PTO. (2 marks)', 'c) PTO speeds are 540 and 1000 rev/min. The PTO drives rotary implements such as a rotavator, a thresher, a fodder chopper or a sprayer pump.', null, '[{"point": "540 and 1000 rev/min (1 mark); a use, e.g. driving rotavator, thresher, sprayer pump (1 mark)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns19', 3, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS19c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS19c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS19c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS19c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A power tiller with a 0.7 m wide rotary tiller works at 2.5 km/h with a field efficiency of 75 %.

a) Calculate the theoretical and the effective field capacity (ha/h). (2.5 marks)', 'a) Theoretical field capacity = width x speed/10 = 0.7 x 2.5/10 = 0.175 ha/h. Effective field capacity = 0.175 x 0.75 = 0.131 ha/h.', null, '[{"point": "Theoretical = 0.7 x 2.5/10 = 0.175 ha/h", "marks": 1}, {"point": "Effective = 0.175 x 0.75 = 0.131 ha/h", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns20', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS20a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS20a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS20a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS20a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A power tiller with a 0.7 m wide rotary tiller works at 2.5 km/h with a field efficiency of 75 %.

b) How long will it take to till a 0.5 ha plot? (1 mark)', 'b) Time for 0.5 ha = 0.5/0.131 = 3.8 hours.', null, '[{"point": "Time = 0.5/0.131 = 3.8 h", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns20', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS20b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS20b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A power tiller with a 0.7 m wide rotary tiller works at 2.5 km/h with a field efficiency of 75 %.

c) The fuel consumption is 1.8 L/h. Find the fuel needed per hectare. (1.5 marks)', 'c) Fuel per hectare = 1.8 L/h / 0.131 ha/h = 13.7 L/ha.', null, '[{"point": "Fuel = 1.8/0.131 = 13.7 L/ha", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns20', 3, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS20c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS20c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS20c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Power tillers in hill farming.

a) Give three reasons why a power tiller is suited to small terraced fields. (3 marks)', 'a) A power tiller is light and narrow, so it can work on small terraces and turn at the field ends; it costs and uses much less than a four-wheel tractor; and it can drive a rotavator, plough, trailer or pump through the engine power.', null, '[{"point": "Any three: light, small turning radius, narrow width fits terraces, low cost and fuel use, can be used with trailer/ pump/ rotavator, easy to transport (1 mark each)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns21', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS21a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS21a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS21a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS21a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Power tillers in hill farming.

b) State two routine maintenance jobs on a power tiller after each day''s work. (2 marks)', 'b) After work, wash off mud, clean or replace the air-cleaner element if dusty, check and top up engine oil, grease the lubrication points and chain case, and tighten loose nuts and bolts; check for fuel or oil leaks before storing.', null, '[{"point": "Any two: clean the air cleaner, check/ top up engine oil, grease points, clean the machine of mud and tighten bolts, check fuel/ water leaks (1 mark each)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns21', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS21b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS21b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS21b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS21b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The rational formula for peak runoff is Q = C i A / 360, with Q in m3/s, i in mm/h and A in hectares.

a) What does the runoff coefficient C depend on? (1.5 marks)', 'a) C depends on the type of land cover, the soil texture and its infiltration capacity, the slope, and how wet the soil already is; bare compacted steep land has a high C and forest or grass a low C.', null, '[{"point": "Land use/ cover, soil type and infiltration, slope, rainfall intensity, wetness of soil (any three)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns22', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS22a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS22a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS22a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The rational formula for peak runoff is Q = C i A / 360, with Q in m3/s, i in mm/h and A in hectares.

b) Calculate Q for C = 0.35, i = 60 mm/h and A = 8 ha. (1.5 marks)', 'b) Q = 0.35 x 60 x 8/360 = 168/360 = 0.467 m3/s.', null, '[{"point": "Q = 0.35 x 60 x 8/360 = 0.467 m3/s", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns22', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS22b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS22b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS22b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The rational formula for peak runoff is Q = C i A / 360, with Q in m3/s, i in mm/h and A in hectares.

c) Suggest two measures to reduce peak runoff from a farm. (2 marks)', 'c) Contour bunds or terraces, cover crops and mulch, grassed waterways and farm ponds all slow runoff and increase infiltration, which lowers the peak.', null, '[{"point": "Any two: contour bunds/ terraces, cover crops/ mulch, farm ponds, grassed waterways, more vegetation (1 mark each)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns22', 3, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS22c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS22c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS22c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS22c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Drainage of farmland.

a) State two reasons for providing drainage in agricultural land. (2 marks)', 'a) Drainage removes excess water so that roots get air, prevents the water table rising and salts collecting in the root zone, and lets machinery work the land on time.', null, '[{"point": "Remove excess water to give root aeration, prevent waterlogging and salinity, allow timely field work (any two)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns23', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS23a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS23a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS23a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS23a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Drainage of farmland.

b) Differentiate surface drainage from sub-surface drainage. (1.5 marks)', 'b) Surface drainage uses open ditches and graded land to remove ponded water; sub-surface drainage uses buried perforated pipes or tiles (or mole drains) to lower the water table below the root zone.', null, '[{"point": "Surface drains: open ditches removing excess water from the surface; sub-surface: buried pipes/ tile drains lowering the water table", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns23', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS23b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS23b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS23b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Drainage of farmland.

c) A drainage coefficient of 25 mm/day is adopted for a 20 ha field. Find the discharge the main drain must carry in m3/s. (1.5 marks)', 'c) 20 ha = 200,000 m2. Daily volume = 0.025 m x 200,000 = 5,000 m3. Discharge = 5,000/86,400 = 0.058 m3/s.', null, '[{"point": "Volume = 0.025 x 200,000 m2 = 5,000 m3/day = 0.0579 m3/s", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns23', 3, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS23c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS23c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS23c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A rectangular sharp-crested weir with two end contractions is 0.9 m long and the head over the crest is 0.15 m.

a) Write the Francis formula for discharge. (1 mark)', 'a) Francis formula: Q = 1.84 (L - 0.1 n H) H^(3/2), with Q in m3/s and L and H in metres; n = 2 for two end contractions.', null, '[{"point": "Q = 1.84 (L - 0.1 n H) H^1.5 (SI units), n = number of end contractions", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns24', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS24a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS24a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A rectangular sharp-crested weir with two end contractions is 0.9 m long and the head over the crest is 0.15 m.

b) Find the discharge in L/s. (2 marks)', 'b) Effective length = 0.9 - 0.1 x 2 x 0.15 = 0.87 m. H^1.5 = 0.15^1.5 = 0.0581. Q = 1.84 x 0.87 x 0.0581 = 0.093 m3/s = 93 L/s.', null, '[{"point": "Q = 1.84 x (0.9 - 0.03) x 0.15^1.5 = 0.093 m3/s = 93 L/s", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns24', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS24b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS24b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS24b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS24b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A rectangular sharp-crested weir with two end contractions is 0.9 m long and the head over the crest is 0.15 m.

c) State two uses of a weir in agriculture. (2 marks)', 'c) A weir is used to measure the flow in an irrigation channel and to raise or divert the water level to feed canals.', null, '[{"point": "Any two: measuring channel flow, diverting/ raising water level for irrigation, controlling flow in a stream (1 mark each)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns24', 3, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS24c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS24c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS24c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS24c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A centrifugal pump delivers 10 L/s at 20 m head and takes 3 kW at 1450 rev/min.

a) State the affinity laws. (1.5 marks)', 'a) For the same pump and impeller: discharge is proportional to speed, head to the square of the speed and power to the cube of the speed.', null, '[{"point": "Q proportional to N; H proportional to N squared; P proportional to N cubed", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns25', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS25a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS25a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS25a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A centrifugal pump delivers 10 L/s at 20 m head and takes 3 kW at 1450 rev/min.

b) Find the discharge, head and power when the speed is raised to 1750 rev/min. (2.5 marks)', 'b) Speed ratio = 1750/1450 = 1.207. Q2 = 10 x 1.207 = 12.07 L/s; H2 = 20 x 1.207^2 = 29.1 m; P2 = 3 x 1.207^3 = 5.27 kW.', null, '[{"point": "Ratio = 1.207: Q = 12.07 L/s; H = 29.1 m; P = 5.27 kW", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns25', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS25b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS25b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS25b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS25b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A centrifugal pump delivers 10 L/s at 20 m head and takes 3 kW at 1450 rev/min.

c) What is priming and why is it required? (1 mark)', 'c) Priming is filling the suction pipe and pump casing with water before starting, so that air is driven out; a centrifugal pump full of air cannot create enough suction to lift water.', null, '[{"point": "Filling suction pipe and casing with water to expel air, since a centrifugal pump cannot pump air", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns25', 3, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS25c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS25c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A tractor''s driving wheels would move at 8.0 km/h with no slip, but under load the tractor moves at 7.2 km/h with a drawbar pull of 8 kN. The power at the axle is 25 kW.

a) Calculate the wheel slip. (1 mark)', 'a) Slip = (theoretical speed - actual speed)/theoretical speed = (8.0 - 7.2)/8.0 = 0.10 = 10 %.', null, '[{"point": "Slip = (8.0 - 7.2)/8.0 = 10 %", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns26', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS26a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS26a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A tractor''s driving wheels would move at 8.0 km/h with no slip, but under load the tractor moves at 7.2 km/h with a drawbar pull of 8 kN. The power at the axle is 25 kW.

b) Calculate the drawbar power. (2 marks)', 'b) Drawbar power = pull x speed = 8 kN x (7.2/3.6) m/s = 8 x 2 = 16 kW.', null, '[{"point": "Drawbar power = 8 kN x 7.2/3.6 = 16 kW", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns26', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS26b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS26b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS26b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS26b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A tractor''s driving wheels would move at 8.0 km/h with no slip, but under load the tractor moves at 7.2 km/h with a drawbar pull of 8 kN. The power at the axle is 25 kW.

c) Calculate the traction efficiency and name one way of improving traction. (2 marks)', 'c) Traction efficiency = drawbar power/axle power = 16/25 = 64 %. Traction improves with added ballast or wheel weights, correct tyre inflation, suitable lugs and good weight transfer from the implement.', null, '[{"point": "Traction efficiency = 16/25 = 64 %; improvement e.g. wheel weights/ ballast, correct tyre pressure, lugged tyres, weight transfer by hitch", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns26', 3, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS26c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS26c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS26c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS26c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Engine systems.

a) Differentiate air cooling from water cooling of an engine, giving one advantage of each. (2.5 marks)', 'a) In an air-cooled engine fins on the cylinder and a fan carry heat directly to the air; it is simple, light and has no coolant to leak, but cooling is less uniform. A water-cooled engine circulates coolant through a jacket, a pump and a radiator with a thermostat; it keeps the temperature uniform and is quieter, so it is used in most tractors.', null, '[{"point": "Air cooling: fins, fan, simple and light, no coolant leaks; water cooling: radiator, pump, thermostat, uniform cooling, quieter and used on tractors (2.5 marks)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns27', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS27a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS27a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS27a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS27a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Engine systems.

b) Name the three functions of the engine lubricating oil other than reducing friction. (1.5 marks)', 'b) Besides cutting friction, oil carries heat away from the pistons and bearings, helps seal the piston rings against the cylinder, cleans by carrying away dirt, and protects against rust and corrosion.', null, '[{"point": "Any three: cooling, sealing piston rings, cleaning, protecting from corrosion", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns27', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS27b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS27b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS27b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Engine systems.

c) What is the purpose of the oil filter? (1 mark)', 'c) The filter removes dust, metal particles and carbon from the oil so that bearings and cylinders are not worn by them.', null, '[{"point": "Removes dirt, metal particles and carbon from oil to protect bearings", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns27', 3, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS27c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS27c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Fuel system of a diesel engine.

a) List the main parts of the fuel system in the order the fuel passes through them. (2 marks)', 'a) Fuel tank, lift (feed) pump, filter, injection pump, high-pressure pipes and injectors (a second fine filter is usually fitted before the injection pump).', null, '[{"point": "Fuel tank, lift (feed) pump, primary filter, injection pump, secondary filter, high-pressure pipes, injectors (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns28', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS28a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS28a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS28a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS28a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Fuel system of a diesel engine.

b) What is the function of the injector? (1.5 marks)', 'b) The injector atomises the fuel into a fine spray at high pressure and directs it into the combustion chamber at the correct moment, so that it mixes with the hot compressed air and burns properly.', null, '[{"point": "Sprays fuel as fine mist at high pressure into the compressed air in the combustion chamber, at the right time (1.5 marks)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns28', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS28b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS28b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS28b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Fuel system of a diesel engine.

c) Why must air be removed (bled) from the fuel line? (1.5 marks)', 'c) Air bubbles are compressible, so the injection pump pushes them instead of fuel; fuel delivery stops or becomes uneven, and the engine fails to start or stalls.', null, '[{"point": "Air in the line compresses and stops fuel delivery, causing hard starting or engine stalling (1.5 marks)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns28', 3, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS28c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS28c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS28c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Farm workshop and materials.

a) Differentiate arc welding from gas welding. (2 marks)', 'a) Arc welding melts the edges of the metals with the heat of an electric arc between an electrode and the work; it is fast and gives deep penetration. Gas welding uses a flame (oxygen with acetylene) to melt the edges, with a filler rod; it gives good control on thin sheet and is useful for repairs.', null, '[{"point": "Arc: heat from an electric arc between electrode and work, fast, deep penetration; gas: oxy-acetylene flame heats the metal, filler rod added, better for thin sheets and repairs (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns29', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS29a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS29a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS29a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS29a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Farm workshop and materials.

b) Give two differences between mild steel and cast iron. (2 marks)', 'b) Mild steel has little carbon (roughly 0.15-0.25 %), is tough and ductile, and can be bent and welded easily. Cast iron has more than about 2 % carbon, is hard and brittle, is strong in compression and is easily cast into shapes such as engine blocks, but it cannot be bent and is difficult to weld.', null, '[{"point": "Any two: mild steel low carbon (about 0.15-0.25 %), tough, ductile, weldable; cast iron high carbon (above 2 %), brittle, good in compression, cast easily, hard to weld (1 mark each)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns29', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS29b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS29b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS29b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS29b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Farm workshop and materials.

c) What is the purpose of a flux in welding or brazing? (1 mark)', 'c) Flux dissolves surface oxides and shields the molten metal from the air so that the filler metal wets the surface and the joint is clean and strong.', null, '[{"point": "Cleans the surface by dissolving oxides and protects the joint from air so a sound joint forms (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-ns29', 3, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NS29c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS29c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 1: Drip irrigation for a mandarin orchard
A farmer in a Dzongkhag plans to irrigate a 0.5 ha mandarin orchard with a drip system. There are 200 trees planted at 5 m x 5 m. The water source is a spring-fed tank 12 m below the orchard; water must be lifted by an electric pump through a filter and a header to the laterals. Design data: reference evapotranspiration ETo = 4.5 mm/day; crop coefficient Kc = 0.70; irrigation efficiency of the drip system 90 %; each tree is given 4 emitters of 4 litres/hour; the 200 trees are irrigated in two equal sets of 100 trees; total pump head including lift, friction and emitter pressure is 30 m; overall pump efficiency is 55 %.

Calculate (i) the daily water requirement per tree, (ii) the running time needed for one set and for the two sets together, and (iii) the flow the pump must deliver to one set (in L/s). (20 marks)', '(i) ETc = Kc x ETo = 0.70 x 4.5 = 3.15 mm/day. Each tree occupies 5 x 5 = 25 m2, so it needs 3.15 x 25 = 78.75 litres/day of crop water; with 90 % efficiency the water applied is 78.75/0.90 = 87.5 litres per tree per day.
(ii) Four emitters of 4 L/h give 16 L/h per tree, so one set runs 87.5/16 = 5.47 hours (about 5.5 h). Two sets run in turn: 2 x 5.47 = 10.9 hours a day, which is acceptable for a daytime schedule.
(iii) One set serves 100 trees x 16 L/h = 1,600 L/h = 1.6 m3/h = 0.444 L/s.', null, '[{"point": "(i) ETc = 4.5 x 0.70 = 3.15 mm/day; per tree 3.15 x 25 = 78.75 L; gross 78.75/0.90 = 87.5 L/day", "marks": 6}, {"point": "(ii) Emitter discharge per tree = 4 x 4 = 16 L/h; time = 87.5/16 = 5.5 h per set; two sets = 10.9 h per day", "marks": 7}, {"point": "(iii) Flow for one set = 100 x 16 = 1,600 L/h = 0.444 L/s", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case1', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC1Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 1: Drip irrigation for a mandarin orchard
A farmer in a Dzongkhag plans to irrigate a 0.5 ha mandarin orchard with a drip system. There are 200 trees planted at 5 m x 5 m. The water source is a spring-fed tank 12 m below the orchard; water must be lifted by an electric pump through a filter and a header to the laterals. Design data: reference evapotranspiration ETo = 4.5 mm/day; crop coefficient Kc = 0.70; irrigation efficiency of the drip system 90 %; each tree is given 4 emitters of 4 litres/hour; the 200 trees are irrigated in two equal sets of 100 trees; total pump head including lift, friction and emitter pressure is 30 m; overall pump efficiency is 55 %.

Calculate the power the pump motor must supply and list the main components of the system in the order the water passes, with the function of each. (15 marks)', 'Pump duty: Q = 0.444 L/s = 0.000444 m3/s, H = 30 m. Water power = rho g Q H = 1000 x 9.81 x 0.000444 x 30 = 131 W. Motor power required = 131/0.55 = 238 W, so a standard 0.37 kW (0.5 hp) motor is selected with some margin.
Components in order: source tank (stores water and gives steady supply); pump (lifts and pressurises); non-return valve and gate valve (protect pump and control flow); filter - screen, disc or sand (removes particles that block emitters); fertigation unit or injector (adds fertiliser to the water); main and sub-main pipes (carry water to each set); control valve for each set (to irrigate the two sets in turn); laterals along the tree rows (small-diameter polyethylene pipes); emitters (give the water drop by drop at a fixed rate); flush valves at the lateral ends (to clean out dirt).', null, '[{"point": "Hydraulic power = 1000 x 9.81 x 0.000444 x 30 = 131 W", "marks": 4}, {"point": "Input power = 131/0.55 = 238 W (a 0.37 kW motor would be chosen)", "marks": 3}, {"point": "Components: tank, pump, filter, fertigation unit/ valve, main and sub-main, laterals, emitters, flush valves (1 mark each with functions)", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case1', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC1Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 1: Drip irrigation for a mandarin orchard
A farmer in a Dzongkhag plans to irrigate a 0.5 ha mandarin orchard with a drip system. There are 200 trees planted at 5 m x 5 m. The water source is a spring-fed tank 12 m below the orchard; water must be lifted by an electric pump through a filter and a header to the laterals. Design data: reference evapotranspiration ETo = 4.5 mm/day; crop coefficient Kc = 0.70; irrigation efficiency of the drip system 90 %; each tree is given 4 emitters of 4 litres/hour; the 200 trees are irrigated in two equal sets of 100 trees; total pump head including lift, friction and emitter pressure is 30 m; overall pump efficiency is 55 %.

Explain how the farmer should operate and maintain the system, and discuss the advantages and the problems of drip irrigation in a hill orchard. (15 marks)', 'Operation: irrigate set 1 and then set 2 each day according to the schedule, adjusted when rain falls; read the pressure gauges before and after the filter - a rising difference shows a dirty filter, a fall in pressure at the end of laterals shows leaks or blockage. Clean the screen or disc filter every week (more often in the rainy season), flush the sub-mains and the lateral ends every one or two weeks, and inject fertiliser slowly after the water has been running for a while.
Maintenance: treat the system with a mild acid or chlorine solution when scale or algae build up, replace damaged emitters and tubes (rodents, birds and farm animals may bite them), keep tubes covered or shaded from strong sunlight, drain the lines before freezing weather and store the spare parts.
Advantages in a hill orchard: it works on sloping and uneven land without levelling, saves water because only the root zone is wetted, reduces weeds and labour and allows fertigation. Problems: initial cost, clogging when water is not clean, damage by rodents, wild animals or people, and the need for trained farmers and spare parts supply.', null, '[{"point": "Operation: schedule by set, check pressure, fertigate, cleaning of filter each week, flushing laterals", "marks": 5}, {"point": "Maintenance/ clogging control: acid/ chlorine treatment for scale/ algae, replacement of broken emitters, protect pipes from sun and animals, winter drainage", "marks": 5}, {"point": "Advantages (water saving, slopes, weeds, fertigation, labour) and problems (cost, clogging, damage by rodents/ wild animals, skill)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case1', 3, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC1Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 2: Gravity pipe irrigation scheme for a hill village
A village group wants to bring spring water 2,000 m through a buried HDPE pipe to an irrigation tank. The intake is 30 m higher than the tank inlet. The design flow is 6 L/s. The Hazen-Williams coefficient is C = 140. The pipe is rated for a working pressure of 0.6 MPa. A residual head of 10 m must remain at the tank inlet. The friction loss is given by hf = 10.67 L Q^1.852 / (C^1.852 d^4.87), with L in m, Q in m3/s and d in m. Pipes of inside diameter 75 mm, 90 mm and 110 mm are available.

Calculate the friction loss for the three pipe sizes, choose the smallest suitable size and state the residual head obtained with it. (20 marks)', 'The available head is 30 m, and 10 m must remain at the outlet, so the friction loss must not exceed 30 - 10 = 20 m. With Q = 0.006 m3/s and L = 2000 m the formula gives: d = 0.075 m: hf = 52.3 m; d = 0.09 m: hf = 21.5 m; d = 0.11 m: hf = 8.1 m. The 75 mm and 90 mm pipes lose more than 20 m (the water would not reach the tank with the required head), so the 110 mm pipe is the smallest that works. Its velocity = Q/A = 0.006/(pi x 0.11^2/4) = 0.63 m/s, a sensible value (neither too slow nor so fast that surge or erosion occurs). Residual head = 30 - 8.1 = 21.9 m, which is greater than 10 m.', null, '[{"point": "Allowable friction loss = 30 - 10 = 20 m", "marks": 5}, {"point": "75 mm: 52.3 m and 90 mm: 21.5 m both exceed 20 m so are rejected (values may be re-derived from the formula)", "marks": 6}, {"point": "110 mm: 8.1 m is acceptable; velocity = 0.63 m/s", "marks": 5}, {"point": "Residual head = 30 - 8.1 = 21.9 m (above the 10 m required)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case2', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC2Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 2: Gravity pipe irrigation scheme for a hill village
A village group wants to bring spring water 2,000 m through a buried HDPE pipe to an irrigation tank. The intake is 30 m higher than the tank inlet. The design flow is 6 L/s. The Hazen-Williams coefficient is C = 140. The pipe is rated for a working pressure of 0.6 MPa. A residual head of 10 m must remain at the tank inlet. The friction loss is given by hf = 10.67 L Q^1.852 / (C^1.852 d^4.87), with L in m, Q in m3/s and d in m. Pipes of inside diameter 75 mm, 90 mm and 110 mm are available.

Check whether the pipe pressure rating is adequate, and explain the purpose of break pressure tanks, air valves and wash-out valves in such a pipeline. (15 marks)', 'Static pressure with the pipe full and the flow stopped is the elevation difference: 30 m of water = 30 x 9.81 = 294 kPa = 0.29 MPa. This is below the rated 0.6 MPa, with a margin that also covers moderate surge when a valve is closed, so the pipe is adequate. (If a pipeline dropped far more, for example over 60 m, a break-pressure tank would be needed.)
A break-pressure tank is an open tank that cuts the pressure to atmospheric at that point and restarts the hydraulic gradient, so pipe sections never exceed their rating. An air valve fitted at each high point releases trapped air that would block the flow and lets air in when the line is emptied; a wash-out valve at each low point allows silt and sediment to be flushed out; isolation (gate) valves allow sections to be repaired without draining the whole line.', null, '[{"point": "Static pressure = 30 m x 9.81 kPa/m = 294 kPa = 0.29 MPa < 0.6 MPa, so adequate (with margin for surge)", "marks": 5}, {"point": "Break pressure tank: reduces head to zero when static head would exceed rating", "marks": 3}, {"point": "Air valves at high points release/admit air; wash-out valves at low points remove silt; also isolation valves", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case2', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC2Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 2: Gravity pipe irrigation scheme for a hill village
A village group wants to bring spring water 2,000 m through a buried HDPE pipe to an irrigation tank. The intake is 30 m higher than the tank inlet. The design flow is 6 L/s. The Hazen-Williams coefficient is C = 140. The pipe is rated for a working pressure of 0.6 MPa. A residual head of 10 m must remain at the tank inlet. The friction loss is given by hf = 10.67 L Q^1.852 / (C^1.852 d^4.87), with L in m, Q in m3/s and d in m. Pipes of inside diameter 75 mm, 90 mm and 110 mm are available.

Describe how the village should organise water sharing and maintenance of the scheme, and name three common faults in a gravity pipeline with their remedies. (15 marks)', 'Organisation: farmers form a water-users'' group with a chairperson and a trained caretaker. They agree a rotation roster (days and hours for each plot or group), a small monthly fee and labour contribution for repairs, and keep records of repairs and meetings. The tank outlet has a control valve so that the caretaker, not individual farmers, controls the sharing.
Faults and remedies: (1) air-lock - flow is weak because air collects at a high point; open the air valve or release air at the highest outlet and fill the line slowly. (2) leak or broken pipe - found by wet ground or falling flow; dig, cut out the damaged piece and fit a coupling or repair clamp. (3) blocked intake screen or silted tank - flow falls; clean the screen and flush the silt through the wash-out valve.
The spring catchment and the intake must be fenced and protected from animals, landslips and pollution so that supply stays steady.', null, '[{"point": "Organisation: water user group/ committee, rotation roster, fees/ labour contribution, caretaker, records", "marks": 6}, {"point": "Three faults with remedies: air-lock (open air valve), leaks/ broken pipe (repair coupling), silted intake or blocked screen (clean)", "marks": 6}, {"point": "Protection of source/ catchment and intake, link to the case", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case2', 3, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC2Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 3: A small rice mill
A farmers'' group runs a small rice mill that processes 2,000 kg of paddy a day (8 working hours). The mill has a pre-cleaner, a rubber-roll husker, a paddy separator, a polisher and a grader. A trial with one day''s paddy gave: husk 20 % of the paddy mass, bran and polish 8 %, and milled rice 68 % (of which 75 % was whole kernels), the remaining 4 % being dust and loss. The group wants to use the husk as fuel; take the heating value of husk as 14 MJ/kg and 1 kWh = 3.6 MJ.

Prepare a mass balance of the day''s milling in kilograms (husk, bran, milled rice, whole and broken rice, losses), and calculate the head rice yield. (15 marks)', 'Husk = 0.20 x 2000 = 400 kg; bran and polish = 0.08 x 2000 = 160 kg; milled rice = 0.68 x 2000 = 1,360 kg; dust and loss = 0.04 x 2000 = 80 kg. Total = 400 + 160 + 1360 + 80 = 2,000 kg, so the balance closes. Of the milled rice, whole (head) kernels = 0.75 x 1360 = 1,020 kg and broken rice = 340 kg. Head rice yield = 1020/2000 = 51 % of the paddy.', null, '[{"point": "Husk = 400 kg; bran and polish = 160 kg; milled rice = 1,360 kg; loss = 80 kg (sum 2,000 kg)", "marks": 7}, {"point": "Whole kernels = 0.75 x 1,360 = 1,020 kg; broken = 340 kg", "marks": 4}, {"point": "Head rice yield = 1,020/2,000 = 51 %", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case3', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC3Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC3Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 3: A small rice mill
A farmers'' group runs a small rice mill that processes 2,000 kg of paddy a day (8 working hours). The mill has a pre-cleaner, a rubber-roll husker, a paddy separator, a polisher and a grader. A trial with one day''s paddy gave: husk 20 % of the paddy mass, bran and polish 8 %, and milled rice 68 % (of which 75 % was whole kernels), the remaining 4 % being dust and loss. The group wants to use the husk as fuel; take the heating value of husk as 14 MJ/kg and 1 kWh = 3.6 MJ.

Calculate the heat energy available from the day''s husk, and the electrical power that a husk gasifier-engine set of 15 % overall efficiency could supply over the 8 hours. (15 marks)', 'Heat in husk = 400 kg x 14 MJ/kg = 5,600 MJ = 5,600/3.6 = 1,556 kWh. With an overall efficiency of 15 %, electrical energy = 0.15 x 1,556 = 233 kWh per day. Spread over 8 hours the average power is 233/8 = 29 kW. This would run a small mill (a husker, polisher and motors of this size need a few tens of kW) and any surplus could be shared with the village; the husk ash can be used as a soil conditioner or in bricks.', null, '[{"point": "Heat = 400 x 14 = 5,600 MJ = 1,556 kWh", "marks": 5}, {"point": "Electricity = 0.15 x 1,556 = 233 kWh per day", "marks": 5}, {"point": "Average power = 233/8 = 29 kW; comment: mill motors need less/ surplus can serve village, ash use", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case3', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC3Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC3Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC3Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC3Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 3: A small rice mill
A farmers'' group runs a small rice mill that processes 2,000 kg of paddy a day (8 working hours). The mill has a pre-cleaner, a rubber-roll husker, a paddy separator, a polisher and a grader. A trial with one day''s paddy gave: husk 20 % of the paddy mass, bran and polish 8 %, and milled rice 68 % (of which 75 % was whole kernels), the remaining 4 % being dust and loss. The group wants to use the husk as fuel; take the heating value of husk as 14 MJ/kg and 1 kWh = 3.6 MJ.

Describe, with the function of each machine, the sequence of operations from paddy to polished rice in this mill, and name two causes of a high percentage of broken rice. (20 marks)', 'Operations: (1) the pre-cleaner removes straw, stones, dust and light grains; (2) the rubber-roll husker takes off the husk by the shear between two rolls turning at different speeds, giving brown rice; (3) the paddy separator returns unhusked paddy to the husker; (4) the whitener or polisher removes the bran layer by friction, giving white rice; (5) the grader (sifter) separates whole, head and broken rice; (6) the rice is dried or cooled if necessary and packed.
Broken rice is caused by paddy dried too fast or too much (cracked kernels, moisture far from about 13-14 %), by excessive polishing, by too small a clearance between the rubber rolls and by rough handling, so the miller should dry the paddy slowly, set the rolls correctly and polish only as much as needed.', null, '[{"point": "Sequence: pre-cleaning, husking, paddy separation, whitening/ polishing, grading, packing (functions)", "marks": 10}, {"point": "Quality: whole vs broken, bran, moisture", "marks": 3}, {"point": "Two causes of breakage: moisture too low/ high, over-milling, old/ cracked grain, wrong roll clearance, rough handling (any two with reason)", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case3', 3, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC3Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC3Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC3Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC3Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 4: A community biogas plant
A village women''s group wants a biogas plant for five households which together keep 12 cattle. Each animal gives 10 kg of fresh dung per day, collected at night in a shed. Biogas yield is 0.04 m3 per kg of fresh dung; the heating value of the gas is 22 MJ/m3. The dung is mixed with an equal mass of water and the retention time is 40 days. The families now use LPG (heating value 46 MJ/kg) in stoves that are 55 % efficient; biogas stoves are also 55 % efficient. Take 1 kg of slurry as 1 litre.

Calculate (i) the daily gas production, (ii) the daily slurry production, (iii) the digester volume, and (iv) the LPG saved per day and per year. (20 marks)', '(i) Dung = 12 x 10 = 120 kg/day; gas = 120 x 0.04 = 4.8 m3/day. (ii) Slurry = 120 kg dung + 120 kg water = 240 kg = 240 litres per day. (iii) Digester volume = 240 L x 40 days = 9,600 L = 9.6 m3 (a gas holder is provided above or beside this volume). (iv) Energy in the gas = 4.8 x 22 = 105.6 MJ/day. Because the two stoves have equal efficiency the same heat is needed, so LPG replaced = 105.6/46 = 2.30 kg/day, about 2.3 x 365 = 838 kg per year.', null, '[{"point": "(i) 12 x 10 x 0.04 = 4.8 m3/day", "marks": 4}, {"point": "(ii) Dung 120 kg + water 120 kg = 240 kg = 240 L", "marks": 4}, {"point": "(iii) 240 x 40 = 9,600 L = 9.6 m3 (gas holder extra)", "marks": 5}, {"point": "(iv) Energy = 4.8 x 22 = 105.6 MJ; LPG = 105.6/46 = 2.3 kg/day = about 838 kg/year", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case4', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC4Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC4Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC4Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC4Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 4: A community biogas plant
A village women''s group wants a biogas plant for five households which together keep 12 cattle. Each animal gives 10 kg of fresh dung per day, collected at night in a shed. Biogas yield is 0.04 m3 per kg of fresh dung; the heating value of the gas is 22 MJ/m3. The dung is mixed with an equal mass of water and the retention time is 40 days. The families now use LPG (heating value 46 MJ/kg) in stoves that are 55 % efficient; biogas stoves are also 55 % efficient. Take 1 kg of slurry as 1 litre.

Draw (describe) a fixed-dome or floating-drum biogas plant and explain the function of its parts. (15 marks)', 'A fixed-dome plant has an underground masonry digester with a dome at the top that stores the gas. Parts: the mixing tank, where dung and water are mixed; the inlet pipe leading to the digester; the digester, where bacteria break down the slurry in the absence of air; the dome (gas holder), which collects the gas and builds pressure as it pushes slurry out; the outlet (compensation) chamber, through which digested slurry leaves; the slurry pit, where the manure is stored; and the gas pipe with a valve leading to the stoves. In a floating-drum plant a steel drum floats on the slurry and rises and falls with the gas volume, giving constant pressure but costing more and corroding; the fixed-dome plant is cheaper and longer-lasting but the gas pressure varies.', null, '[{"point": "Sketch/ description of digester, inlet, outlet, gas holder (dome or drum), gas pipe", "marks": 6}, {"point": "Function of each part: mixing tank, inlet pipe, digester, dome/ drum storing gas, outlet/ compensation tank, slurry pit, gas outlet pipe and valve", "marks": 6}, {"point": "Difference between the two designs (pressure, cost, durability)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case4', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC4Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC4Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC4Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC4Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 4: A community biogas plant
A village women''s group wants a biogas plant for five households which together keep 12 cattle. Each animal gives 10 kg of fresh dung per day, collected at night in a shed. Biogas yield is 0.04 m3 per kg of fresh dung; the heating value of the gas is 22 MJ/m3. The dung is mixed with an equal mass of water and the retention time is 40 days. The families now use LPG (heating value 46 MJ/kg) in stoves that are 55 % efficient; biogas stoves are also 55 % efficient. Take 1 kg of slurry as 1 litre.

Discuss the factors that affect the working of the plant in cold hill areas and the way the digested slurry should be used, and list the safety precautions for biogas. (15 marks)', 'Gas production falls when the digester is cold, because bacteria work best at about 30-35 degC; in cold hills the plant is built partly underground, insulated or covered by a plastic greenhouse, sited in sun, given a longer retention time and fed with warm water. Regular feeding, fresh dung, a suitable dung-to-water ratio and avoiding soap, disinfectant, antibiotics or too much oil also keep the bacteria healthy.
The digested slurry is rich in plant nutrients and has few odours or weed seeds; it is used wet or dried on the fields, or composted with straw, and improves soil structure.
Safety: biogas is mostly methane, which is flammable and explosive when mixed with air, so check pipes and joints for leaks (soapy water), keep flames away from the plant, ventilate the kitchen, close the valve when not in use and never enter or lean over the digester or the outlet pit because of lack of oxygen and toxic gases.', null, '[{"point": "Temperature, retention time, dung quality and feeding regularity, pH/ C:N, no antibiotics/ detergent; keeping the plant warm (insulation, greenhouse, bigger digester)", "marks": 6}, {"point": "Use of slurry as manure (nutrients, composting, application)", "marks": 4}, {"point": "Safety: leakage, ventilation, flame, methane flammable, no entry into digester, regular inspection", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case4', 3, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC4Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC4Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC4Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC4Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 5: Soil conservation on a steep maize field
A 1 ha maize field on a 25 % slope is losing soil. The Universal Soil Loss Equation factors for the present practice (ploughing up and down the slope) are R = 400, K = 0.28, LS = 2.5, C = 0.40 and P = 1.0. The group plans (a) contour cultivation with grass strips and bench terracing, which brings P to 0.40, and (b) in addition, a cover crop and mulch, which reduce C to 0.10. Take the soil bulk density as 1.3 t/m3, the tolerable soil loss as 10 t/ha/year, and a vertical interval between terraces of 1.2 m. The slope length (horizontal) to be terraced is 60 m.

Use the USLE (A = R K LS C P) to find the present soil loss, the loss after (a) and the loss after (a) + (b); compare each with the tolerable loss and calculate the depth of soil lost per year at present. (20 marks)', 'Present: A = 400 x 0.28 x 2.5 x 0.40 x 1.0 = 112 t/ha/year, more than 11 times the tolerable limit of 10 t/ha/year. After (a): A = 400 x 0.28 x 2.5 x 0.40 x 0.40 = 44.8 t/ha/year, better but still four times too high. After (a) and (b): A = 400 x 0.28 x 2.5 x 0.10 x 0.40 = 11.2 t/ha/year, just above the tolerable 10 t/ha/year, so a further small step (for example grassed risers on the terraces) is advisable. Depth of soil removed at present = 112 t/ha / 1.3 t/m3 = 86.2 m3/ha = 8.6 mm spread over the field each year, which is serious because soil forms very slowly.', null, '[{"point": "Present A = 400 x 0.28 x 2.5 x 0.40 x 1.0 = 112 t/ha/year", "marks": 5}, {"point": "After (a) A = 400 x 0.28 x 2.5 x 0.40 x 0.40 = 44.8 t/ha/year, still above 10", "marks": 5}, {"point": "After (a)+(b) A = 400 x 0.28 x 2.5 x 0.10 x 0.40 = 11.2 t/ha/year, close to 10 (slightly above)", "marks": 5}, {"point": "Depth lost at present = 112/1.3 = 86 m3/ha = 8.6 mm per year", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case5', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC5Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC5Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC5Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC5Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 5: Soil conservation on a steep maize field
A 1 ha maize field on a 25 % slope is losing soil. The Universal Soil Loss Equation factors for the present practice (ploughing up and down the slope) are R = 400, K = 0.28, LS = 2.5, C = 0.40 and P = 1.0. The group plans (a) contour cultivation with grass strips and bench terracing, which brings P to 0.40, and (b) in addition, a cover crop and mulch, which reduce C to 0.10. Take the soil bulk density as 1.3 t/m3, the tolerable soil loss as 10 t/ha/year, and a vertical interval between terraces of 1.2 m. The slope length (horizontal) to be terraced is 60 m.

Design the bench terraces: find the horizontal spacing, the number of terraces on the 60 m slope length, and describe the cross-section and features of a bench terrace. (15 marks)', 'Horizontal interval between terraces = vertical interval/slope = 1.2/0.25 = 4.8 m. Number of terraces over 60 m = 60/4.8 = 12.5, so 12 terraces are built. A bench terrace is a level step cut into the hillside; each has a flat or slightly inward-sloping tread for cultivation, a riser (the steep face) stabilised with stones or grass, an inner drain to carry surplus water safely to a stable waterway, and a diversion drain at the top of the field to keep outside runoff away. Because the riser takes up part of the width, the cultivated area is less than 1 ha.', null, '[{"point": "Horizontal interval = VI/slope = 1.2/0.25 = 4.8 m", "marks": 5}, {"point": "Number = 60/4.8 = 12.5, so about 12 terraces", "marks": 4}, {"point": "Features: level or slightly inward-sloping bench, riser (stone/ grass), outlet drain, diversion drain at top, tread width", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case5', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC5Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC5Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC5Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC5Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 5: Soil conservation on a steep maize field
A 1 ha maize field on a 25 % slope is losing soil. The Universal Soil Loss Equation factors for the present practice (ploughing up and down the slope) are R = 400, K = 0.28, LS = 2.5, C = 0.40 and P = 1.0. The group plans (a) contour cultivation with grass strips and bench terracing, which brings P to 0.40, and (b) in addition, a cover crop and mulch, which reduce C to 0.10. Take the soil bulk density as 1.3 t/m3, the tolerable soil loss as 10 t/ha/year, and a vertical interval between terraces of 1.2 m. The slope length (horizontal) to be terraced is 60 m.

Suggest agronomic and vegetative measures that complement the structures, and explain how the group should monitor the benefit. (15 marks)', 'Complementary measures: plant fodder grass or leguminous hedges along the contour and on the risers; keep the soil covered with a cover crop or mulch; use crop rotation and mixed or intercropping; reduce tillage; plant fruit or fodder trees at the terrace edges; and line the drains with grass. Monitoring: after each heavy rain check terraces and drains for breaks and clear silt; put erosion pins or marked stakes in the field to measure soil level changes; compare maize yield and the sediment trapped in the drains over the years; and repair damaged risers before the next monsoon.', null, '[{"point": "Measures: contour hedgerows (grass, fodder), cover crops, mulching, mixed cropping, agroforestry on risers, grassed waterways, minimum tillage", "marks": 8}, {"point": "Monitoring: soil depth/ erosion pins, sediment in drains, yields, crop cover, after storms; maintain terraces", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case5', 3, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC5Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC5Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC5Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC5Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 6: Rainwater harvesting for a farm household
A farm household wishes to collect roof rainwater for kitchen-garden irrigation and animals. The roof catchment is 80 m2 (plan area), the annual rainfall is 1,500 mm, the runoff coefficient of the roof is 0.80 and the collection (loss and first-flush) efficiency is 0.90. The daily need is 200 litres, and the longest dry spell to be covered is 90 days. A cylindrical masonry tank of 2.5 m inside diameter is proposed.

Calculate the yearly volume of water that can be harvested and the storage volume needed for the dry spell, and check whether the harvest meets the yearly need. (15 marks)', 'Annual harvest = catchment area x rainfall x runoff coefficient x collection efficiency = 80 m2 x 1.5 m x 0.80 x 0.90 = 86.4 m3. Storage for the longest dry spell = 200 L/day x 90 days = 18,000 L = 18 m3. Yearly demand = 200 x 365 = 73,000 L = 73 m3, which is less than 86.4 m3, so the supply is enough in principle if the tank is big enough to carry water through the dry spell (rain falls only in part of the year).', null, '[{"point": "Harvest = 80 x 1.5 x 0.80 x 0.90 = 86.4 m3/year", "marks": 6}, {"point": "Storage = 200 x 90 = 18,000 L = 18 m3", "marks": 5}, {"point": "Yearly need = 200 x 365 = 73 m3 < 86.4 m3, so the harvest meets it (about 85 % of harvest is used)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case6', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC6Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC6Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC6Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC6Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 6: Rainwater harvesting for a farm household
A farm household wishes to collect roof rainwater for kitchen-garden irrigation and animals. The roof catchment is 80 m2 (plan area), the annual rainfall is 1,500 mm, the runoff coefficient of the roof is 0.80 and the collection (loss and first-flush) efficiency is 0.90. The daily need is 200 litres, and the longest dry spell to be covered is 90 days. A cylindrical masonry tank of 2.5 m inside diameter is proposed.

Find the height of the tank required for 18 m3 and describe the parts and layout of the harvesting system, including a first-flush device. (20 marks)', 'Floor area of the tank = pi x 2.5^2/4 = 4.91 m2. Height for 18 m3 = 18/4.91 = 3.67 m, so a water depth of about 3.7 m, with an additional 0.3 m of free board for the overflow level.
System: a clean sloping roof; gutters with a slight slope to collect the rainwater; a downpipe; a mesh or sand filter to stop leaves; a first-flush diverter that throws away the first part of each storm (for example about 40 litres for this roof if 0.5 litre per m2 is adopted), which washes off dust and bird droppings; the covered tank with a manhole for cleaning, an overflow pipe leading away from the foundations, and an outlet tap above the sludge level. A tight cover keeps out light, insects and mosquitoes.', null, '[{"point": "Area = pi x 1.25^2 = 4.91 m2; height = 18/4.91 = 3.67 m, say 3.7 m plus 0.3 m free board", "marks": 6}, {"point": "Parts: roof, gutters, downpipe, filter/ screen, first-flush diverter, tank with inlet, overflow, outlet tap, cover, manhole", "marks": 8}, {"point": "First flush: discards the first dirty rain from the roof (about 0.5 L per m2 = 40 L); improves quality", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case6', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC6Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC6Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC6Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC6Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 6: Rainwater harvesting for a farm household
A farm household wishes to collect roof rainwater for kitchen-garden irrigation and animals. The roof catchment is 80 m2 (plan area), the annual rainfall is 1,500 mm, the runoff coefficient of the roof is 0.80 and the collection (loss and first-flush) efficiency is 0.90. The daily need is 200 litres, and the longest dry spell to be covered is 90 days. A cylindrical masonry tank of 2.5 m inside diameter is proposed.

Suggest how the stored water should be used and protected from contamination, and compare this method with piped supply for farm use. (15 marks)', 'The water is used for kitchen-garden irrigation with a can or small drip system, for animals and for washing; if it is to be used for drinking it must first be filtered and disinfected (boiling or chlorination). Protect the tank with a tight cover and mesh on all openings, clean the roof and gutters before the rainy season, discard the first flush, scrub the tank once a year and keep animals away. Compared with piped supply, rainwater harvesting is cheap, needs no power and is available at the farm, but the quantity depends on the rainfall and the tank size and quality needs care; piped supply is more reliable but needs a source, long pipes and fees.', null, '[{"point": "Use: drip/ can irrigation, animals, washing; drinking only after treatment", "marks": 4}, {"point": "Protection: cover, clean roof and gutters, first flush, regular cleaning, chlorination/ boiling", "marks": 6}, {"point": "Comparison: low cost, no energy, local, but depends on rain, limited volume; piped supply reliable but costly", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case6', 3, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC6Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC6Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC6Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC6Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 7: A small polyhouse for vegetables
A farmers'' group is building a polyhouse (greenhouse) of 8 m width and 20 m length with a gable roof: side walls 2.5 m high, ridge 1.5 m above the walls (roof slope length 4.27 m each side). Its volume is about 600 m3 and its total surface (walls, gables and roof) is 322.9 m2. The cover is UV-stabilised polythene with an overall heat-transfer coefficient U = 6.5 W/m2 K. In winter, the inside is to be kept 15 K above the night outside temperature. For summer cooling, 30 air changes per hour are wanted.

Calculate the floor area, the night heat loss in kW (Q = U A dT) and the heat needed during a 10-hour night in kWh and MJ. (15 marks)', 'Floor area = 8 x 20 = 160 m2. Heat loss rate = U A dT = 6.5 x 322.9 x 15 = 31,481 W = 31.5 kW. For a 10-hour night the energy = 31.5 x 10 = 315 kWh = 315 x 3.6 = 1,133 MJ. This large figure shows why simple measures (double layer, thermal screens, ground heat storage, choosing crops for the season) are valuable.', null, '[{"point": "Floor area = 8 x 20 = 160 m2", "marks": 3}, {"point": "Heat loss = 6.5 x 322.9 x 15 = 31,480 W = 31.5 kW", "marks": 6}, {"point": "Energy for 10 h = 315 kWh = 1,133 MJ", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case7', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC7Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC7Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC7Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC7Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 7: A small polyhouse for vegetables
A farmers'' group is building a polyhouse (greenhouse) of 8 m width and 20 m length with a gable roof: side walls 2.5 m high, ridge 1.5 m above the walls (roof slope length 4.27 m each side). Its volume is about 600 m3 and its total surface (walls, gables and roof) is 322.9 m2. The cover is UV-stabilised polythene with an overall heat-transfer coefficient U = 6.5 W/m2 K. In winter, the inside is to be kept 15 K above the night outside temperature. For summer cooling, 30 air changes per hour are wanted.

Calculate the ventilation rate needed in summer, the number of exhaust fans of 6,000 m3/h capacity, and explain natural ventilation, evaporative cooling and shading as alternatives. (20 marks)', 'Ventilation rate = 30 air changes/h x 600 m3 = 18,000 m3/h = 5 m3/s. Fans of 6,000 m3/h are needed: 18,000/6,000 = 3 fans. Natural ventilation uses roof and side vents; warm air leaves at the ridge and cooler air enters at the sides (stack effect) with the help of wind, and insect nets keep pests out, but it is weak on still days. Evaporative cooling pulls air through a wet pad at one end with exhaust fans at the other; the evaporation of water lowers the air temperature and raises humidity, so it suits dry weather. Shade nets or whitewash on the cover cut the solar heat entering the house.', null, '[{"point": "Air flow = 30 x 600 = 18,000 m3/h", "marks": 5}, {"point": "Number of fans = 18,000/6,000 = 3", "marks": 4}, {"point": "Natural ventilation: side and roof vents (wind and stack effect), insect net", "marks": 4}, {"point": "Evaporative cooling pad and fan; shade nets/ whitewash to reduce solar gain", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case7', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC7Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC7Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC7Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC7Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 7: A small polyhouse for vegetables
A farmers'' group is building a polyhouse (greenhouse) of 8 m width and 20 m length with a gable roof: side walls 2.5 m high, ridge 1.5 m above the walls (roof slope length 4.27 m each side). Its volume is about 600 m3 and its total surface (walls, gables and roof) is 322.9 m2. The cover is UV-stabilised polythene with an overall heat-transfer coefficient U = 6.5 W/m2 K. In winter, the inside is to be kept 15 K above the night outside temperature. For summer cooling, 30 air changes per hour are wanted.

Describe the main structural parts of the polyhouse and the care of the polythene cover, and give two benefits and two difficulties of polyhouse farming. (15 marks)', 'Structure: a firm foundation with anchor posts in concrete; a frame of galvanised iron pipes forming the sides and roof arches; purlins along the length and diagonal bracing to resist wind; a door with an airlock; the UV-stabilised polythene fixed with clips and rails and stretched tight so that it does not flap. Cover care: avoid sharp edges, repair tears quickly with tape, wash dust off occasionally and replace it after about three to five years, when it turns brittle. Benefits: crops can be grown in the cold season or out of season, plants are protected from frost and heavy rain, yields and quality improve and water is saved. Difficulties: high initial cost, overheating in summer, the build-up of pests and diseases and the need for skilled management.', null, '[{"point": "Structure: foundation, GI pipe frame/ arches, purlins, bracing, door, cover, fixing (clips)", "marks": 6}, {"point": "Care of cover: tight, avoid sharp edges, repair tears, clean, replace in 3-5 years", "marks": 4}, {"point": "Benefits (off-season crops, protection, better yield, water saving) and difficulties (cost, heat, pests, skill)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case7', 3, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC7Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC7Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC7Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC7Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 8: A potato store for a farmers'' group
A farmers'' group wants to store 10 tonnes of seed and table potatoes for 4 months in a ventilated store. The potatoes give off respiration heat of 35 W per tonne. The bulk density of potatoes is 650 kg/m3 and the safe pile depth is 3 m. The store is to be cooled by outside night air that is 2 K cooler than the potato pile on average. Take the specific heat of air as 1,005 J/kg K and its density as 1.2 kg/m3.

Calculate (i) the volume and floor area of the potato pile, and (ii) the total respiration heat in W and the energy produced in one day in kWh. (15 marks)', '(i) Volume of potatoes = 10,000 kg/650 kg/m3 = 15.4 m3. For a pile 3 m deep the floor area = 15.4/3 = 5.1 m2 (the actual store is larger, because of aisles and air ducts). (ii) Respiration heat = 10 t x 35 W/t = 350 W = 0.35 kW. In one day this is 0.35 x 24 = 8.4 kWh of heat that must be removed.', null, '[{"point": "(i) Volume = 10,000/650 = 15.4 m3", "marks": 4}, {"point": "(i) Floor area = 15.4/3 = 5.1 m2", "marks": 3}, {"point": "(ii) Heat = 10 x 35 = 350 W", "marks": 4}, {"point": "(ii) Energy/day = 0.35 x 24 = 8.4 kWh", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case8', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC8Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC8Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC8Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC8Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 8: A potato store for a farmers'' group
A farmers'' group wants to store 10 tonnes of seed and table potatoes for 4 months in a ventilated store. The potatoes give off respiration heat of 35 W per tonne. The bulk density of potatoes is 650 kg/m3 and the safe pile depth is 3 m. The store is to be cooled by outside night air that is 2 K cooler than the potato pile on average. Take the specific heat of air as 1,005 J/kg K and its density as 1.2 kg/m3.

Calculate the air flow needed to remove the respiration heat when the air warms by 2 K, and explain how ventilation is arranged in a potato store. (20 marks)', 'Heat to be removed = 350 W. Mass flow of air = Q/(cp x dT) = 350/(1005 x 2) = 0.174 kg/s. Volume flow = 0.174/1.2 = 0.145 m3/s = 522 m3/h. The air is forced or drawn through the pile: ducts or a slatted floor under the pile give an even air supply upward through the potatoes, an inlet vent with a louvre and screen admits cool outside air (preferably at night) and a chimney, exhaust vent or fan removes the warm air. A thermostat or a regular manual routine runs the fan when the outside air is cooler than the pile and keeps the air moving to avoid hot spots, condensation and sprouting.', null, '[{"point": "Mass flow = 350/(1005 x 2) = 0.174 kg/s", "marks": 6}, {"point": "Volume flow = 0.174/1.2 = 0.145 m3/s = 522 m3/h", "marks": 5}, {"point": "Ventilation arrangement: floor ducts/ slatted floor, fans, vents with louvers, chimney, controlled by night operation/ thermostat", "marks": 9}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case8', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC8Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC8Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC8Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC8Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 8: A potato store for a farmers'' group
A farmers'' group wants to store 10 tonnes of seed and table potatoes for 4 months in a ventilated store. The potatoes give off respiration heat of 35 W per tonne. The bulk density of potatoes is 650 kg/m3 and the safe pile depth is 3 m. The store is to be cooled by outside night air that is 2 K cooler than the potato pile on average. Take the specific heat of air as 1,005 J/kg K and its density as 1.2 kg/m3.

Describe the construction of the store and the practices needed before and during storage to keep losses low. (15 marks)', 'Construction: a dry, well-drained site; a raised floor with ducts; walls and roof insulated against heat and frost; light excluded (light turns potatoes green); doors and vents screened against rats and birds; strong bins or crates so that the pile depth does not exceed the safe depth.
Before storage: allow harvested tubers to cure and dry so that the skin sets and small wounds heal; sort out cut, rotten or diseased tubers; clean and disinfect the store.
During storage: check the temperature and humidity regularly; ventilate at night; remove rotting tubers early before they infect others; and watch for sprouting and pests. Table and seed potatoes are kept separately because their storage temperatures differ.', null, '[{"point": "Construction: raised dry floor, insulated walls/ roof, dark (light excluded), rodent-proof, ventilation, bins/ crates", "marks": 6}, {"point": "Before storage: curing/ drying of skin, sorting out damaged/ diseased tubers, cleaning store", "marks": 5}, {"point": "During storage: temperature/ humidity checks, remove rotten tubers, avoid light and sprouting, pest control", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case8', 3, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC8Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC8Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC8Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC8Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 9: Planning puddling with power tillers
A village cooperative must puddle 12 ha of rice fields within 10 working days, with 6 working hours per day. A power tiller with a 0.8 m wide rotary puddler works at 3.5 km/h with a field efficiency of 70 %. The tiller uses 2.0 L of petrol per hour and each tiller needs an operator paid Nu 500 per day. Petrol costs Nu 100 per litre. (Currency values are given as data for the exercise.)

Calculate the theoretical and effective field capacity, the total hours of work needed for 12 ha and the minimum number of power tillers required to finish in time. (15 marks)', 'Theoretical capacity = width x speed/10 = 0.8 x 3.5/10 = 0.28 ha/h. Effective capacity = 0.28 x 0.70 = 0.196 ha/h. Hours needed = 12/0.196 = 61.2 h. One tiller can work 10 days x 6 h = 60 h, which is just short of 61.2 h, so two tillers are needed to finish within the time (each working about 31 hours, about 5 days).', null, '[{"point": "Theoretical = 0.8 x 3.5/10 = 0.28 ha/h", "marks": 3}, {"point": "Effective = 0.28 x 0.70 = 0.196 ha/h", "marks": 3}, {"point": "Time = 12/0.196 = 61.2 h", "marks": 4}, {"point": "Hours available per tiller = 10 x 6 = 60 h so 61.2/60 = 1.02, so 2 tillers", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case9', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC9Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC9Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC9Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC9Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 9: Planning puddling with power tillers
A village cooperative must puddle 12 ha of rice fields within 10 working days, with 6 working hours per day. A power tiller with a 0.8 m wide rotary puddler works at 3.5 km/h with a field efficiency of 70 %. The tiller uses 2.0 L of petrol per hour and each tiller needs an operator paid Nu 500 per day. Petrol costs Nu 100 per litre. (Currency values are given as data for the exercise.)

Find the fuel and the labour cost per hectare and for the whole 12 ha when two tillers are used. (15 marks)', 'Fuel per hectare = 2.0 L/h / 0.196 ha/h = 10.2 L/ha; at Nu 100 per litre = Nu 1,020 per ha, so for 12 ha about Nu 12,245. Labour: total working time is 61.2 h; at 6 h a day this is 10.2 operator-days (for example 2 operators for about 5.1 days each); at Nu 500 per day the cost = Nu 5,100, i.e. Nu 425 per ha. Fuel and operator cost together = 1,020 + 425 = about Nu 1,445 per hectare (without fixed costs and repair).', null, '[{"point": "Fuel per ha = 2.0/0.196 = 10.2 L; cost = Nu 1,020/ha", "marks": 5}, {"point": "Total fuel cost = 12 x 1,020 = Nu 12,245 (about)", "marks": 3}, {"point": "Labour: each tiller works about 5.1 days, i.e. 61.2 h/6 = 10.2 operator-days in total, Nu 5,100 (Nu 425 per ha)", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case9', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC9Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC9Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC9Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC9Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 9: Planning puddling with power tillers
A village cooperative must puddle 12 ha of rice fields within 10 working days, with 6 working hours per day. A power tiller with a 0.8 m wide rotary puddler works at 3.5 km/h with a field efficiency of 70 %. The tiller uses 2.0 L of petrol per hour and each tiller needs an operator paid Nu 500 per day. Petrol costs Nu 100 per litre. (Currency values are given as data for the exercise.)

Describe the main parts of a power tiller and the adjustments and precautions needed when it is used for puddling. (20 marks)', 'A power tiller has a small diesel or petrol engine, a clutch and a gearbox, a transmission to the driving wheels or the rotary shaft, a handle frame with the controls (throttle, clutch, steering clutches), the rotary blades or puddler drum, and a hitch for a trailer or a plough. For puddling, iron cage wheels are fitted in place of rubber tyres to avoid slipping in mud, the depth is set with the depth wheel or tail wheel, a low gear is selected and the field is flooded to the right depth. Precautions: remove stones and stumps, keep the blade guards in place, stop the engine for any cleaning or adjustment, never refuel while hot, and wash, grease and tighten the machine after work.', null, '[{"point": "Parts: engine, clutch, transmission/ gearbox, handles, wheels/ cage wheels, tiller shaft/ rotary blades, hitch, controls", "marks": 8}, {"point": "Adjustments: depth, wheel type (cage wheels), speed/ gear, water level", "marks": 6}, {"point": "Precautions: avoid stones/ stumps, keep guards, fuel safety, clean and grease after work", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case9', 3, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC9Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC9Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC9Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC9Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 10: A village milk chilling and pasteurising unit
A dairy cooperative collects 500 litres of milk each day, arriving at 35 degC after milking. The milk (density 1.03 kg/L, specific heat 3.93 kJ/kg K) must be cooled to 4 degC. Part of the milk is then heated in a batch pasteuriser from 4 degC to 63 degC and held at 63 degC for 30 minutes before being cooled again. The chiller works with a coefficient of performance (COP) of 3.

Calculate the mass of milk, the heat to be removed when cooling it from 35 degC to 4 degC (kJ and kWh), and the electrical energy needed by the chiller. (15 marks)', 'Mass of milk = 500 x 1.03 = 515 kg. Heat to remove = m c dT = 515 x 3.93 x (35 - 4) = 62,742 kJ = 62,742/3,600 = 17.4 kWh. With a COP of 3 the electrical energy = 17.4/3 = 5.8 kWh per day.', null, '[{"point": "Mass = 500 x 1.03 = 515 kg", "marks": 3}, {"point": "Heat = 515 x 3.93 x 31 = 62,742 kJ = 17.4 kWh", "marks": 6}, {"point": "Electrical energy = 17.4/3 = 5.8 kWh", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case10', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC10Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC10Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC10Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC10Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 10: A village milk chilling and pasteurising unit
A dairy cooperative collects 500 litres of milk each day, arriving at 35 degC after milking. The milk (density 1.03 kg/L, specific heat 3.93 kJ/kg K) must be cooled to 4 degC. Part of the milk is then heated in a batch pasteuriser from 4 degC to 63 degC and held at 63 degC for 30 minutes before being cooled again. The chiller works with a coefficient of performance (COP) of 3.

Calculate the heat needed to bring the whole 515 kg of milk from 4 degC to 63 degC, and state what a heat-recovery arrangement would do to this figure. (15 marks)', 'Heat = m c dT = 515 x 3.93 x (63 - 4) = 119,413 kJ, which is 119,413/3,600 = 33.2 kWh of thermal energy (before losses from the vessel and boiler). In a plant with a regenerative heat exchanger, the hot pasteurised milk preheats the incoming cold milk, so a large part of this heat is recovered and the cooling load later is also reduced; the heating and cooling needs are then much smaller than these simple figures.', null, '[{"point": "Heat = 515 x 3.93 x 59 = 119,413 kJ", "marks": 6}, {"point": "= 33.2 kWh", "marks": 4}, {"point": "Regeneration/ heat exchange between hot and cold milk lowers the heating and cooling loads; real systems add losses", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case10', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC10Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC10Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC10Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC10Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 10: A village milk chilling and pasteurising unit
A dairy cooperative collects 500 litres of milk each day, arriving at 35 degC after milking. The milk (density 1.03 kg/L, specific heat 3.93 kJ/kg K) must be cooled to 4 degC. Part of the milk is then heated in a batch pasteuriser from 4 degC to 63 degC and held at 63 degC for 30 minutes before being cooled again. The chiller works with a coefficient of performance (COP) of 3.

Explain why milk is pasteurised and cooled, how the batch (holder) method works and what checks show that pasteurisation was successful. (20 marks)', 'Raw milk is a rich food for bacteria and may carry disease organisms, so it is heated enough to destroy harmful bacteria without greatly changing its taste or nutrients; rapid cooling to about 4 degC then stops the growth of the bacteria that remain and keeps the milk fresh for longer. In the batch (low-temperature long-time) method the milk is heated in a jacketed vat with steam or hot water in the jacket while it is stirred, held at 63 degC for 30 minutes, then cooled quickly with chilled water. A thermometer and recorder show that the temperature and holding time were met. The alkaline phosphatase test (the enzyme is destroyed by correct pasteurisation) is used for checking, together with careful cleaning of vats, pipes and cans after every use.', null, '[{"point": "Purpose: kill disease organisms (e.g. tuberculosis, brucella), extend shelf-life; cooling stops growth of bacteria", "marks": 6}, {"point": "Batch method: heat in jacketed vat with stirring to 63 degC, hold for 30 min, cool rapidly; temperature recorder", "marks": 7}, {"point": "Checks: temperature chart, alkaline phosphatase test, hygiene and cleaning (CIP)", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case10', 3, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC10Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC10Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC10Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC10Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 11: Solar drying of chilli
A women''s group dries 100 kg of fresh red chilli at 80 % moisture (wet basis) to 10 % (wet basis) in a solar tunnel dryer in 2 days. Take the latent heat of vaporisation as 2.5 MJ/kg of water. The dryer''s overall efficiency (water evaporation energy divided by solar energy falling on the collector) is 30 %, and the solar radiation is 18 MJ/m2 per day.

Calculate the dry matter, the final mass and the mass of water that must be removed. (15 marks)', 'Dry matter = (1 - 0.80) x 100 = 20 kg. This does not change during drying. Final mass at 10 % moisture (wet basis) = 20/0.90 = 22.2 kg. Water removed = 100 - 22.2 = 77.8 kg.', null, '[{"point": "Dry matter = 100 x 0.20 = 20 kg", "marks": 5}, {"point": "Final mass = 20/0.90 = 22.2 kg", "marks": 5}, {"point": "Water removed = 100 - 22.2 = 77.8 kg", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case11', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC11Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC11Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC11Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC11Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 11: Solar drying of chilli
A women''s group dries 100 kg of fresh red chilli at 80 % moisture (wet basis) to 10 % (wet basis) in a solar tunnel dryer in 2 days. Take the latent heat of vaporisation as 2.5 MJ/kg of water. The dryer''s overall efficiency (water evaporation energy divided by solar energy falling on the collector) is 30 %, and the solar radiation is 18 MJ/m2 per day.

Calculate the energy needed for evaporation and the collector area required for drying in 2 days. (20 marks)', 'Energy to evaporate the water = 77.8 kg x 2.5 MJ/kg = 194.4 MJ. With an overall efficiency of 30 %, the solar energy that must fall on the dryer = 194.4/0.30 = 648 MJ. Each square metre receives 18 MJ per day, i.e. 36 MJ in 2 days. Collector (dryer) area = 648/36 = 18 m2.', null, '[{"point": "Evaporation energy = 77.8 x 2.5 = 194.4 MJ", "marks": 6}, {"point": "Solar energy needed = 194.4/0.30 = 648 MJ", "marks": 6}, {"point": "Area = 648/(18 x 2) = 18 m2", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case11', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC11Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC11Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC11Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC11Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 11: Solar drying of chilli
A women''s group dries 100 kg of fresh red chilli at 80 % moisture (wet basis) to 10 % (wet basis) in a solar tunnel dryer in 2 days. Take the latent heat of vaporisation as 2.5 MJ/kg of water. The dryer''s overall efficiency (water evaporation energy divided by solar energy falling on the collector) is 30 %, and the solar radiation is 18 MJ/m2 per day.

Describe the advantages of a solar tunnel dryer over sun drying on the ground, and the precautions needed for good-quality dried chilli. (15 marks)', 'A solar tunnel dryer is a covered frame with a transparent plastic cover; the trapped heat warms the air, which moves through (by natural flow or a small fan) and carries away moisture. Compared with drying on the ground it protects the chilli from rain, dust, animals and insects, dries it faster and more evenly, gives cleaner, brighter-coloured chilli of better quality with less loss and mould, and allows drying in cloudy periods. For good quality: wash and sort the fruit, spread it in a thin single layer on clean trays, turn it regularly, keep the vents open to let moisture out, dry to a safe moisture of about 10 %, cool it and pack in airtight bags kept dry.', null, '[{"point": "Advantages: protected from rain, dust, birds, insects; faster, even drying; hygiene; better colour/ quality; less loss", "marks": 8}, {"point": "Precautions: spread thin, turn, dry to safe moisture, avoid overloading, clean trays, store in airtight bags", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case11', 3, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC11Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC11Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC11Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC11Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 12: A farm road and a cross-drainage culvert
A 2.5 km farm road is to be built to link a group of farms to the highway. At one place the road crosses a gully draining a catchment of 15 ha. Design data: runoff coefficient C = 0.40; design rainfall intensity i = 80 mm/h; the rational formula Q = C i A/360 (Q in m3/s, i in mm/h, A in ha) is to be used; the culvert will be a circular concrete pipe, laid at a slope of 2 % with Manning''s n = 0.013, flowing full, for which Q = (0.3117/n) D^(8/3) S^(1/2) (D in m); standard pipe sizes are 0.6 m, 0.75 m, 0.9 m and 1.2 m.

Calculate the design flood, the theoretical pipe diameter, and select the standard size; check the capacity of the size selected. (20 marks)', 'Design flood Q = C i A/360 = 0.40 x 80 x 15/360 = 1.333 m3/s. Required diameter from the formula: D^(8/3) = Q n/(0.3117 S^(1/2)) = 1.333 x 0.013/(0.3117 x 0.1414) = 0.3932, so D = 0.3932^(3/8) = 0.705 m. The next standard size is 0.75 m. Check: full-flow capacity of the 0.75 m pipe = (0.3117/0.013) x 0.75^(2.667) x 0.1414 = 1.57 m3/s, which is greater than 1.33 m3/s, so the pipe is adequate (a larger pipe or two pipes would be used if blockage by debris is likely). Velocity = 1.57/0.442 = 3.6 m/s, high enough to keep the pipe clean, but the outlet needs a stone apron against scour.', null, '[{"point": "Q = 0.40 x 80 x 15/360 = 1.33 m3/s", "marks": 5}, {"point": "D = (Qn/(0.3117 sqrt(S)))^(3/8) = 0.705 m", "marks": 7}, {"point": "Next standard size above 0.705 m: 0.75 m", "marks": 3}, {"point": "Capacity of 0.75 m = 1.57 m3/s > 1.33 m3/s (velocity about 3.6 m/s); size is adequate", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case12', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC12Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC12Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC12Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC12Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 12: A farm road and a cross-drainage culvert
A 2.5 km farm road is to be built to link a group of farms to the highway. At one place the road crosses a gully draining a catchment of 15 ha. Design data: runoff coefficient C = 0.40; design rainfall intensity i = 80 mm/h; the rational formula Q = C i A/360 (Q in m3/s, i in mm/h, A in ha) is to be used; the culvert will be a circular concrete pipe, laid at a slope of 2 % with Manning''s n = 0.013, flowing full, for which Q = (0.3117/n) D^(8/3) S^(1/2) (D in m); standard pipe sizes are 0.6 m, 0.75 m, 0.9 m and 1.2 m.

Describe the main design features of the farm road: cross-section, camber, side drains and gradient, and the layers of the road pavement. (15 marks)', 'A farm road is made wide enough for a tractor and trailer (a carriageway of about 3 to 3.75 m is common) with passing places at intervals and a shoulder on each side. The surface is given a camber or cross-fall so that rain flows quickly into the side drains, which are cut along the hill side and slope gently so the water does not erode them; at intervals the water is led under the road through cross-drainage culverts like the one above. The gradient is kept as gentle as the ground allows, and very steep reaches are paved or concreted. A pavement has a compacted subgrade, a sub-base of coarse granular material, a base of crushed stone or gravel and a wearing course on top; on weak soil more thickness is needed.', null, '[{"point": "Width of carriageway for farm vehicles/ tractor-trailer (about 3.0-3.75 m with passing places), shoulder", "marks": 3}, {"point": "Camber/ cross-fall to shed water and side drains with proper slope", "marks": 4}, {"point": "Gradient: gentle, steeper sections protected; hairpins; layers of subgrade, sub-base, base and wearing course", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case12', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC12Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC12Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC12Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC12Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 12: A farm road and a cross-drainage culvert
A 2.5 km farm road is to be built to link a group of farms to the highway. At one place the road crosses a gully draining a catchment of 15 ha. Design data: runoff coefficient C = 0.40; design rainfall intensity i = 80 mm/h; the rational formula Q = C i A/360 (Q in m3/s, i in mm/h, A in ha) is to be used; the culvert will be a circular concrete pipe, laid at a slope of 2 % with Manning''s n = 0.013, flowing full, for which Q = (0.3117/n) D^(8/3) S^(1/2) (D in m); standard pipe sizes are 0.6 m, 0.75 m, 0.9 m and 1.2 m.

Explain how the road and culvert should be maintained and the measures to prevent landslips and erosion on a hill road. (15 marks)', 'Maintenance: before every monsoon clean the side drains, the culvert inlet and outlet and the catch pits; repair potholes and ruts quickly; regrade the surface to keep the camber; and inspect after heavy rain. To prevent landslips and erosion, cut slopes at a stable angle, build breast and retaining walls where needed, plant grass and shrubs on the cut and fill slopes (bio-engineering), keep surface water away from the slope by catch drains above the cut, and discharge water from culverts only on to stable ground or stone aprons. The culvert should have a headwall and an apron to prevent scour and a trash rack where debris is likely.', null, '[{"point": "Maintenance: clean drains and culvert inlet/ outlet before monsoon, fill potholes, regrade", "marks": 5}, {"point": "Erosion/ landslip control: retaining/ breast walls, bio-engineering with grass/ trees, drain surface water away, cut slopes at stable angles", "marks": 7}, {"point": "Culvert protection: head wall, apron, trash rack", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case12', 3, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC12Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC12Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC12Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC12Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 13: Lifting water for a farm using a solar pump
A farm 40 m above a stream needs 20 m3 of water per day for irrigation and animals. The proposed system is a solar PV pump. The overall efficiency of the pump and motor subsystem is 40 %. The site receives 5 peak sun hours per day and the PV array has a derating (losses) factor of 0.80. Take g = 9.81 m/s2. The alternative is a hydraulic ram working on a stream fall of 3 m.

Calculate the daily hydraulic energy, the electrical energy required, the PV array rating in kWp and the hydraulic power if the water is pumped over 5 hours. (20 marks)', 'Hydraulic energy = rho g V H = 1000 x 9.81 x 20 x 40 = 7.85 MJ = 2.18 kWh per day. Electrical energy = 2.18/0.40 = 5.45 kWh/day. PV array rating = daily energy/(peak sun hours x derating) = 5.45/(5 x 0.80) = 1.36 kWp (say 1.5 kWp, or six 250 Wp panels). If the pumping is done in 5 hours: flow = 20 m3/5 h = 4 m3/h = 1.11 L/s and hydraulic power = 1000 x 9.81 x 0.00111 x 40 = 436 W.', null, '[{"point": "Hydraulic energy = 1000 x 9.81 x 20 x 40/3.6e6 = 2.18 kWh/day", "marks": 5}, {"point": "Electrical energy = 2.18/0.40 = 5.45 kWh/day", "marks": 5}, {"point": "PV rating = 5.45/(5 x 0.80) = 1.36 kWp", "marks": 5}, {"point": "Hydraulic power over 5 h = 20/(5 x 3600) x 1000 x 9.81 x 40 = 436 W", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case13', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC13Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC13Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC13Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC13Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 13: Lifting water for a farm using a solar pump
A farm 40 m above a stream needs 20 m3 of water per day for irrigation and animals. The proposed system is a solar PV pump. The overall efficiency of the pump and motor subsystem is 40 %. The site receives 5 peak sun hours per day and the PV array has a derating (losses) factor of 0.80. Take g = 9.81 m/s2. The alternative is a hydraulic ram working on a stream fall of 3 m.

Describe the parts of the solar pumping system and the advantages and limitations compared with a diesel pump. (15 marks)', 'Parts: the PV array on a tilted support; a controller or inverter that matches the panel voltage to the pump (often with maximum-power-point tracking); the pump and motor (a surface or floating pump from the stream); the delivery pipe; an elevated storage tank (which acts as the ''battery'', so electrical batteries are avoided); a float switch and dry-run protection. Advantages over diesel: no fuel supply, almost no running cost, little maintenance, no noise or smoke. Limitations: high first cost, flow only when the sun shines (so a storage tank is needed), the panels need protection from theft and from falling objects and cleaning.', null, '[{"point": "Parts: PV array, support structure, controller/ inverter, pump (submersible or surface), pipes, storage tank, protection (dry-run, float)", "marks": 7}, {"point": "Advantages: no fuel, low running cost, little maintenance, no noise", "marks": 4}, {"point": "Limitations: high initial cost, output depends on sun, theft/ damage, needs storage", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case13', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC13Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC13Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC13Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC13Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 13: Lifting water for a farm using a solar pump
A farm 40 m above a stream needs 20 m3 of water per day for irrigation and animals. The proposed system is a solar PV pump. The overall efficiency of the pump and motor subsystem is 40 %. The site receives 5 peak sun hours per day and the PV array has a derating (losses) factor of 0.80. Take g = 9.81 m/s2. The alternative is a hydraulic ram working on a stream fall of 3 m.

Compare the solar pump with a hydraulic ram for this farm and recommend one with reasons. Estimate the supply flow a ram of 60 % efficiency would need to deliver 20 m3/day to the 40 m head from a 3 m fall. (15 marks)', 'For a ram, delivered flow q, delivery head h, supply flow Q and fall H are related by efficiency = (q h)/(Q H). Therefore Q = q h/(eta H) = 20 x 40/(0.6 x 3) = 444 m3/day = 5.1 L/s drive water. A ram uses no fuel or electricity, has few moving parts and works day and night, but this stream would have to supply 5 litres per second continuously, and the lift of 40 m from only a 3 m fall is high; the delivery is only a small fraction of the drive flow. The solar pump needs only 1.1 L/s for 5 hours. Unless the stream has a large reliable flow, the solar pump is the better recommendation, with a tank to store water; a ram could be chosen when flow and fall are good and the capital cost must be low.', null, '[{"point": "Ram delivery relation: q h = eta Q H so Q = q h/(eta H) = 20 x 40/(0.6 x 3) = 444 m3/day = 5.1 L/s", "marks": 6}, {"point": "Comparison: ram has no power cost but needs large flow and fall and delivers little; solar needs only small flow", "marks": 5}, {"point": "Recommendation with reason", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case13', 3, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC13Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC13Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC13Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC13Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 14: Land levelling for an irrigated field
A small field is surveyed on a 10 m grid. The ground levels (in m) at the nine grid points, viewed from the north-west corner, are:
Row 1 (north): 100.40, 100.55, 100.70
Row 2: 100.30, 100.45, 100.60
Row 3 (south): 100.10, 100.30, 100.50
The field is to be levelled to a plane at a single level chosen so that the volume of cut equals the volume of fill (average level method). The design level of a grid is found from the weighted mean of the grid levels: corners are used once, edge points twice and the central point four times, divided by 16.

Calculate the design (mean) level of the field. (15 marks)', 'Corner points (used once): 100.40 + 100.70 + 100.10 + 100.50 = 401.70. Edge points (used twice): 100.55 + 100.30 + 100.60 + 100.30 = 401.75, and 2 x 401.75 = 803.50. Centre point (used four times): 4 x 100.45 = 401.80. Sum = 401.70 + 803.50 + 401.80 = 1,607.00; divided by 16 = 100.4375 m, the design level.', null, '[{"point": "Corners: 100.40 + 100.70 + 100.10 + 100.50 = 401.70", "marks": 4}, {"point": "Edge points: 100.55 + 100.30 + 100.60 + 100.30 = 401.75, times 2 = 803.50", "marks": 4}, {"point": "Centre: 100.45 x 4 = 401.80", "marks": 3}, {"point": "Design level = (401.70 + 803.50 + 401.80)/16 = 100.4375 m", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case14', 1, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC14Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC14Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC14Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC14Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 14: Land levelling for an irrigated field
A small field is surveyed on a 10 m grid. The ground levels (in m) at the nine grid points, viewed from the north-west corner, are:
Row 1 (north): 100.40, 100.55, 100.70
Row 2: 100.30, 100.45, 100.60
Row 3 (south): 100.10, 100.30, 100.50
The field is to be levelled to a plane at a single level chosen so that the volume of cut equals the volume of fill (average level method). The design level of a grid is found from the weighted mean of the grid levels: corners are used once, edge points twice and the central point four times, divided by 16.

For each of the four 10 m x 10 m squares find the average ground level, the depth of cut (+) or fill (-) to the design level and the volume, and show that total cut equals total fill. (20 marks)', 'Each square is 100 m2. NW square: mean of (100.40, 100.55, 100.30, 100.45) = 100.425; difference from 100.4375 = -0.0125 m, so volume = -1.25 m3 (fill). NE square: mean of (100.55, 100.70, 100.45, 100.60) = 100.575; +0.1375 m, volume +13.75 m3 (cut). SW square: mean of (100.30, 100.45, 100.10, 100.30) = 100.2875; -0.15 m, volume -15.00 m3 (fill). SE square: mean of (100.45, 100.60, 100.30, 100.50) = 100.4625; +0.025 m, volume +2.50 m3 (cut). Total cut = 13.75 + 2.50 = 16.25 m3 and total fill = 1.25 + 15.00 = 16.25 m3, so cut and fill balance.', null, '[{"point": "NW square mean 100.425: -0.0125 m, volume -1.25 m3 (fill)", "marks": 4}, {"point": "NE square mean 100.575: +0.1375 m, +13.75 m3 (cut)", "marks": 4}, {"point": "SW square mean 100.2875: -0.15 m, -15.0 m3 (fill)", "marks": 4}, {"point": "SE square mean 100.4625: +0.025 m, +2.5 m3 (cut)", "marks": 4}, {"point": "Total cut 16.25 m3 = total fill 16.25 m3", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case14', 2, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC14Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC14Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC14Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC14Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 14: Land levelling for an irrigated field
A small field is surveyed on a 10 m grid. The ground levels (in m) at the nine grid points, viewed from the north-west corner, are:
Row 1 (north): 100.40, 100.55, 100.70
Row 2: 100.30, 100.45, 100.60
Row 3 (south): 100.10, 100.30, 100.50
The field is to be levelled to a plane at a single level chosen so that the volume of cut equals the volume of fill (average level method). The design level of a grid is found from the weighted mean of the grid levels: corners are used once, edge points twice and the central point four times, divided by 16.

Explain why land levelling improves surface irrigation, and describe the equipment and the steps for levelling a field with a tractor-drawn scraper. (15 marks)', 'A level (or evenly graded) field lets water spread across it at the same depth and speed, so every part of the field gets about the same water; high spots are not left dry and low spots are not flooded or waterlogged, water and fertiliser are saved, crops germinate and grow evenly, and machinery works better. Steps: survey the field on a grid and calculate the design level; mark the cut and fill depths with stakes; use a tractor-drawn blade or scraper to cut the high spots and carry soil to the low ones (rough levelling); then make a finishing pass with a leveller or float; re-check levels with the level instrument and correct; finally irrigate to test the distribution and mend remaining uneven areas. Topsoil is kept aside and spread back after deep cuts.', null, '[{"point": "Benefits: uniform water distribution, less waterlogging/ deep percolation, water saving, better yield and crop establishment, easier machinery", "marks": 7}, {"point": "Steps: survey/ grid, stakes with cut/ fill, rough levelling with blade or scraper, finer finishing/ float, check with level, irrigate to test", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'agriculture-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Agriculture Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-agrinew2-case14', 3, null, null, (select id from public.specialisations where code = 'agriculture-engineering'), null)
  returning id
)
insert into me_q select 'NC14Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC14Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC14Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC14Q3';
commit;

-- ME Paper III (Technical, Mining): new questions, batch 2: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'mining', 'Mining' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'mining') is null then raise exception 'unknown specialisation mining'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A quarry uses a track-mounted drill to make blast holes of 7 m length (bench height 6 m plus sub-drilling), burden 2.5 m and spacing 3 m.

a) The net penetration rate is 30 m per hour and the drill works 6 effective hours a day. How many holes can it drill in a day? (2 marks)', 'a) The drill makes 30 m/h x 6 h = 180 m of hole per day. Each hole is 7 m long, so 180/7 = 25.7, which means 25 complete holes a day.', null, '[{"point": "Metres per day = 30 x 6 = 180 m; holes = 180/7 = 25.7, so 25 complete holes (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns1', 1, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS1a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A quarry uses a track-mounted drill to make blast holes of 7 m length (bench height 6 m plus sub-drilling), burden 2.5 m and spacing 3 m.

b) What volume of rock (bank volume) will these holes break, if each hole breaks burden x spacing x bench height? (1 mark)', 'b) Each hole breaks burden x spacing x bench height = 2.5 x 3 x 6 = 45 m3 of bank rock. For 25 holes the volume is 1125 m3.', null, '[{"point": "Volume per hole = 2.5 x 3 x 6 = 45 m3; total = 25 x 45 = 1125 m3 (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns1', 2, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS1b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A quarry uses a track-mounted drill to make blast holes of 7 m length (bench height 6 m plus sub-drilling), burden 2.5 m and spacing 3 m.

c) State two differences between top-hammer and down-the-hole (DTH) drilling. (2 marks)', 'c) In top-hammer drilling the hammer is at the surface and the impact travels through the drill rods, so energy is lost in the rod joints and the hole may deviate as depth increases; it suits small-diameter and shallow holes. In DTH drilling the hammer is behind the bit inside the hole, so the energy goes directly to the rock, the penetration rate stays almost constant with depth and the holes are straighter and can be deeper and of larger diameter.', null, '[{"point": "Top-hammer: the percussion is produced outside the hole and passed through the rods, so energy falls as the hole gets deeper, good for shallow holes; DTH: the hammer follows the bit down the hole, the penetration rate stays nearly constant and holes are straighter at depth (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns1', 3, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS1c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'An ore block holds 100,000 t at a grade of 2.5 percent metal. Mining recovery is 90 percent. During mining, waste of zero grade is mixed with the ore so that the waste is 10 percent of the total material sent to the mill.

a) Define dilution and mining recovery. (2 marks)', 'a) Dilution is the mixing of waste rock or sub-economic material with the ore during mining, so that the grade of the material sent to the plant is lower than that of the ore in place. Mining recovery is the fraction of the ore in place that is actually extracted; the rest is left in pillars, walls or lost.', null, '[{"point": "Dilution: contamination of ore by waste (or low-grade material) during mining, which lowers the grade; mining recovery: the share of the in-place ore that is actually mined (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns2', 1, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS2a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'An ore block holds 100,000 t at a grade of 2.5 percent metal. Mining recovery is 90 percent. During mining, waste of zero grade is mixed with the ore so that the waste is 10 percent of the total material sent to the mill.

b) Calculate the tonnes of ore mined, the tonnes of waste mixed in, the tonnes of metal in the mill feed and the diluted grade. (3 marks)', 'b) Ore mined = 100,000 x 0.9 = 90,000 t. If waste is 10 percent of the total feed, the waste is 90,000 x 0.10/0.90 = 10,000 t, and the feed is 100,000 t. The metal is only in the ore: 90,000 x 2.5/100 = 2,250 t. Diluted grade = 2,250/100,000 = 2.25 percent, lower than the in-place grade of 2.5 percent.', null, '[{"point": "Ore mined = 100,000 x 0.9 = 90,000 t; waste = 90,000 x 0.10/0.90 = 10,000 t; total feed = 100,000 t; metal = 90,000 x 2.5/100 = 2,250 t; diluted grade = 2.25 percent (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns2', 2, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS2b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 2.0 m run of drill core (200 cm) gives pieces of these lengths in cm: [32, 18, 6, 12, 8, 25, 7, 9, 15, 22] (the rest of the run was lost).

a) Calculate the Rock Quality Designation (RQD). (2 marks)', 'a) RQD is the total length of sound core pieces that are at least 10 cm long, divided by the length of the core run, in percent. The pieces of 10 cm or more are 32, 18, 12, 25, 15, 22, which add up to 124 cm. RQD = 124/200 x 100 = 62.0 percent.', null, '[{"point": "Only pieces of 10 cm or more count: 32, 18, 12, 25, 15, 22 = 124 cm; RQD = 124/200 x 100 = 62.0 percent (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns3', 1, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS3a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 2.0 m run of drill core (200 cm) gives pieces of these lengths in cm: [32, 18, 6, 12, 8, 25, 7, 9, 15, 22] (the rest of the run was lost).

b) Classify the rock mass using Deere''s description, and say what this suggests for slope or tunnel support. (1 mark)', 'b) In Deere''s description, RQD of 90-100 is excellent, 75-90 good, 50-75 fair, 25-50 poor and below 25 very poor. 62.0 percent is fair rock, so the rock mass is jointed and slopes or openings will need a planned support system, such as bolting in the weaker zones, and flatter slope angles than in good rock.', null, '[{"point": "50 to 75 percent is fair quality rock (75-90 good, 25-50 poor); fair rock needs systematic bolting or shotcrete in weak zones and careful slope design (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns3', 2, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS3b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 2.0 m run of drill core (200 cm) gives pieces of these lengths in cm: [32, 18, 6, 12, 8, 25, 7, 9, 15, 22] (the rest of the run was lost).

c) Name two other parameters (apart from RQD) used in the Rock Mass Rating (RMR) system. (2 marks)', 'c) The Rock Mass Rating (RMR) also uses the uniaxial compressive strength of the intact rock, the spacing of the discontinuities, the condition of the discontinuities and the groundwater, with an adjustment for the orientation of the discontinuities.', null, '[{"point": "Any two: uniaxial compressive strength of intact rock, joint spacing, joint condition, groundwater condition, orientation of joints (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns3', 3, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS3c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 20 m high bench face dips at 60 degrees. A continuous joint plane dips out of the face at 40 degrees and daylights at the toe and the crest of the bench (no tension crack, dry). Unit weight of rock 26 kN/m3, joint cohesion 25 kPa, friction angle 30 degrees.

a) State the geometric conditions for planar sliding. (2 marks)', 'a) Planar failure is kinematically possible when the discontinuity strikes nearly parallel to the slope face (within about 20 degrees), it dips out of the face (towards the free space), its dip is smaller than the dip of the face so that it daylights in the face, and its dip is steeper than its friction angle, so that the block can slide.', null, '[{"point": "The plane strikes within about 20 degrees of the face strike; it dips toward the open face; its dip is less than the face dip; and its dip is greater than its friction angle; the plane must daylight in the face (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: UBC EOSC 433, Kinematic analysis of rock slopes (planar failure) https://www.eoas.ubc.ca/courses/eosc433/lecture-material/L4-KinematicAnalysis.pdf (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns4', 1, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS4a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 20 m high bench face dips at 60 degrees. A continuous joint plane dips out of the face at 40 degrees and daylights at the toe and the crest of the bench (no tension crack, dry). Unit weight of rock 26 kN/m3, joint cohesion 25 kPa, friction angle 30 degrees.

b) For a 1 m strip along the face, calculate the length of the failure plane, the weight of the sliding block and the factor of safety, using FoS = (c L + W cos(plane dip) tan(phi)) / (W sin(plane dip)). The block weight is W = 0.5 H^2 gamma (cot(plane dip) - cot(face dip)). (3 marks)', 'b) The plane runs from the toe to the crest, so its length is L = H/sin(40) = 20/0.6428 = 31.11 m per metre of strip. The block weight is W = 0.5 x 20^2 x 26 x (cot 40 - cot 60) = 0.5 x 400 x 26 x (1.1918 - 0.5774) = 3195 kN/m. The resisting force is c L + W cos(40) tan(30) = 778 + 1413 = 2191 kN/m and the driving force is W sin(40) = 2054 kN/m, so FoS = 1.07. A value above 1 means stable in the dry condition (without cohesion the FoS would be only 0.69, below 1), so the stability depends on the cohesion, and water in the joint or loss of cohesion could cause failure.', null, '[{"point": "L = H / sin(plane dip) = 31.11 m; W = 3195 kN/m; FoS = 1.07 (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: UBC EOSC 433, Kinematic analysis of rock slopes (planar failure) https://www.eoas.ubc.ca/courses/eosc433/lecture-material/L4-KinematicAnalysis.pdf (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns4', 2, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS4b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'An underground development drive has a cross-section of 9 m2.

a) Air must move at a mean speed of 0.5 m/s. Calculate the air quantity in m3/s and in m3/min. (2 marks)', 'a) The air quantity is the area times the mean air speed: Q = 9 m2 x 0.5 m/s = 4.5 m3/s, which is 4.5 x 60 = 270 m3/min.', null, '[{"point": "Q = A x v = 9 x 0.5 = 4.5 m3/s = 270 m3/min (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns5', 1, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS5a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'An underground development drive has a cross-section of 9 m2.

b) Methane enters the drive at 0.3 m3/min. To keep the concentration at or below 1 percent by volume, what minimum air quantity (m3/min) is needed to dilute it? Is the quantity in (a) enough? (2 marks)', 'b) To keep methane at 1 percent, the total airflow must be 100 times the gas flow: 0.3 / 0.01 = 30 m3/min. The available 270 m3/min is much greater than 30 m3/min, so dilution is sufficient (the design should still be checked against the air needed for people and diesel equipment, and against the legal limit in force).', null, '[{"point": "Required air = gas flow / allowed fraction = 0.3/0.01 = 30 m3/min; 270 m3/min is more than 30, so enough for dilution (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns5', 2, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS5b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS5b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'An underground development drive has a cross-section of 9 m2.

c) State one use of a main fan and one of an auxiliary fan with ducting. (1 mark)', 'c) The main fan produces the pressure that draws or pushes the air through the whole mine network. An auxiliary fan with flexible ducting takes air to a dead-end heading or a face where the main current does not reach.', null, '[{"point": "Main fan: moves air through the whole mine; auxiliary fan with duct: ventilates a dead-end drive or face that the main current does not reach (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns5', 3, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS5c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS5c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on size reduction and screening.

a) A primary jaw crusher reduces run-of-mine rock of 400 mm (80 percent passing size) to a product of 50 mm (80 percent passing). Calculate the reduction ratio. (1 mark)', 'a) The reduction ratio based on the 80 percent passing sizes is F80/P80 = 400/50 = 8.', null, '[{"point": "Reduction ratio = 400/50 = 8 (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns6', 1, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS6a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS6a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on size reduction and screening.

b) Name the three stages of crushing in a typical aggregate plant and one crusher type for each. (2 marks)', 'b) The primary stage takes the run-of-mine rock and uses a jaw or gyratory crusher; the secondary stage uses a cone crusher or an impact crusher; the tertiary (fine) stage uses a short-head cone crusher or a vertical-shaft impact crusher to give the final aggregate sizes.', null, '[{"point": "Primary (jaw or gyratory), secondary (cone or impact), tertiary/fine (cone, VSI impact) (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns6', 2, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS6b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS6b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS6b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS6b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on size reduction and screening.

c) A screen receives 100 t/h of feed that contains 40 t/h of material larger than the aperture. The oversize product contains 36 t/h of this material. Calculate the screening efficiency based on oversize recovery, and say what is meant by a screen''s blinding. (2 marks)', 'c) Screening efficiency on the oversize is the part of the oversize in the feed that is recovered in the oversize product: 36/40 = 90 percent. The remaining 4 t/h of oversize particles wrongly go through the screen. Blinding is the clogging of the screen openings by wet, sticky or near-size particles, which reduces the open area and the capacity and efficiency.', null, '[{"point": "Efficiency = recovered oversize / oversize in feed = 36/40 = 90 percent; blinding is the blocking of the apertures by sticky or near-size particles, which lowers capacity (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns6', 3, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS6c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS6c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS6c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS6c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A quarry pit collects 40 litres per second of water during the monsoon. The water is pumped to a drain at a total (static plus friction) head of 35 m. The pump efficiency is 65 percent.

a) Calculate the hydraulic (water) power and the shaft power required. (3 marks)', 'a) The hydraulic power is P = rho x g x Q x H, with Q = 40 L/s = 0.040 m3/s. P = 1000 x 9.81 x 0.040 x 35 = 13734 W = 13.73 kW. The pump loses energy, so the shaft power is P/efficiency = 13.73/0.65 = 21.13 kW.', null, '[{"point": "Hydraulic power = rho g Q H = 1000 x 9.81 x 0.040 x 35 = 13734 W = 13.73 kW; shaft power = 13.73/0.65 = 21.13 kW (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns7', 1, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS7a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS7a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS7a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS7a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A quarry pit collects 40 litres per second of water during the monsoon. The water is pumped to a drain at a total (static plus friction) head of 35 m. The pump efficiency is 65 percent.

b) If the pump runs 20 hours a day, find the energy used in kWh per day (use shaft power). (1 mark)', 'b) Energy per day = 21.13 kW x 20 h = 423 kWh.', null, '[{"point": "Energy = 21.13 x 20 = 423 kWh per day (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns7', 2, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS7b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS7b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A quarry pit collects 40 litres per second of water during the monsoon. The water is pumped to a drain at a total (static plus friction) head of 35 m. The pump efficiency is 65 percent.

c) Name one measure to reduce the water entering the pit. (1 mark)', 'c) Water entering the pit can be reduced by catch drains above the pit crest that divert surface runoff, by sealing or grouting cracks, by giving the pit floor a gradient to a sump and by vegetation on the upper slopes that holds the soil and slows runoff.', null, '[{"point": "Diversion (catch) drains above the pit, sealing cracks or cut-off walls, grading the floor to a sump, planting the upper slopes (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns7', 3, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS7c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS7c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Runoff from a 5 ha quarry catchment must be controlled so that muddy water does not enter a stream.

a) Use the rational formula Q = C i A / 360 (Q in m3/s, i in mm/h, A in ha) with C = 0.6 and a design rainfall intensity of 80 mm/h to calculate the peak runoff. (2 marks)', 'a) Using the rational formula, Q = C i A / 360 = 0.6 x 80 x 5 / 360 = 0.667 m3/s. This is the peak flow when the whole catchment contributes.', null, '[{"point": "Q = 0.6 x 80 x 5 / 360 = 0.667 m3/s (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns8', 1, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS8a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS8a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS8a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS8a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Runoff from a 5 ha quarry catchment must be controlled so that muddy water does not enter a stream.

b) What volume of water would a sediment pond receive in 10 minutes at this rate? (1 mark)', 'b) In 10 minutes (600 s) the pond receives 0.667 x 600 = 400 m3.', null, '[{"point": "Volume = 0.667 x 600 s = 400 m3 (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns8', 2, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS8b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS8b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Runoff from a 5 ha quarry catchment must be controlled so that muddy water does not enter a stream.

c) State two features of a good sediment (settling) pond. (2 marks)', 'c) A sediment pond must be large enough for the water to be held long enough for the fine silt to settle, and long and narrow (or fitted with baffles) with the inlet and the outlet at opposite ends so that the water does not short-circuit. It needs a stable spillway to pass floods safely, a protected outlet, and it must be desilted regularly so that its storage is not lost.', null, '[{"point": "Any two: enough volume and length for the water to stay long enough for silt to settle; inlet and outlet at opposite ends with baffles; a stable spillway; regular desilting; outlet lined or protected against erosion (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns8', 3, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS8c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS8c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS8c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS8c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Overburden of 120,000 m3 (bank volume) will be stripped from a quarry and dumped on a hillside terrace. The swell factor (increase in volume) of the broken material is 30 percent, and the dump will be built in lifts to a total height of 15 m.

a) Calculate the volume of loose material to be dumped. (1 mark)', 'a) Broken rock occupies more space than rock in place. Loose volume = bank volume x (1 + swell) = 120,000 x 1.3 = 156,000 m3.', null, '[{"point": "Loose volume = 120,000 x (1 + 0.3) = 156,000 m3 (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns9', 1, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS9a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS9a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Overburden of 120,000 m3 (bank volume) will be stripped from a quarry and dumped on a hillside terrace. The swell factor (increase in volume) of the broken material is 30 percent, and the dump will be built in lifts to a total height of 15 m.

b) Estimate the plan area needed for a flat-topped dump (area = volume/height) and the side of an equivalent square in metres. (2 marks)', 'b) A dump with a flat top and a height of 15 m needs a plan area of about volume/height = 156,000/15 = 10,400 m2, which is 1.04 ha (a square of about 102 m). The real area is larger because the sides slope at the angle of repose, so extra space for the side slopes should be added.', null, '[{"point": "Area = 156,000/15 = 10,400 m2 (1.04 ha); side of square = 102 m (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns9', 2, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS9b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS9b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS9b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS9b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Overburden of 120,000 m3 (bank volume) will be stripped from a quarry and dumped on a hillside terrace. The swell factor (increase in volume) of the broken material is 30 percent, and the dump will be built in lifts to a total height of 15 m.

c) State two precautions to keep the dump stable on a hill slope. (2 marks)', 'c) The topsoil is removed and stored first and the dump is built from the bottom in lifts with a toe wall or a buttress at the foot. Slopes must not be steeper than the angle of repose of the material (and flatter in the monsoon), and the surface, the base and the dump toe must be drained so that water does not build up inside the dump. The dump should not block a stream and should be covered with vegetation after completion.', null, '[{"point": "Any two: clear vegetation and topsoil and save the topsoil; build a toe wall or buttress and a key at the toe; construct in lifts with compaction and a slope not steeper than the angle of repose; drain the surface and the base with ditches and French drains; keep the dump away from streams; plant the slope (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns9', 3, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS9c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS9c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS9c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS9c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In one year a mine recorded 4 lost-time injuries and 36 work days lost, with 400,000 man-hours worked.

a) Calculate the lost-time injury frequency rate (per million man-hours) and the severity rate (days lost per million man-hours). (2 marks)', 'a) The lost-time injury frequency rate is the number of lost-time injuries per million man-hours: 4 x 1,000,000/400,000 = 10.0. The severity rate is the days lost per million man-hours: 36 x 1,000,000/400,000 = 90. The frequency rate tells how often injuries happen and the severity rate how serious they are.', null, '[{"point": "LTIFR = 4 x 1,000,000/400,000 = 10.0; severity rate = 36 x 1,000,000/400,000 = 90 (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns10', 1, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS10a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS10a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS10a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS10a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In one year a mine recorded 4 lost-time injuries and 36 work days lost, with 400,000 man-hours worked.

b) Write the hierarchy of controls, from the most to the least effective, with one example of each for rockfall risk in a quarry. (3 marks)', 'b) The hierarchy of controls ranks the measures from the most to the least effective. Elimination removes the hazard, for example by not letting anyone work below an unstable face. Substitution replaces the hazard, for example mechanical scaling with an excavator instead of hand scaling from below. Engineering controls isolate people from the hazard: catch benches, fences and rockfall barriers, and flatter slopes. Administrative controls change how people work: exclusion zones, inspections, training and permits. Personal protective equipment such as helmets and safety boots is the last line of defence because it depends on the worker.', null, '[{"point": "Elimination (remove the work under unstable face); substitution (use remote or mechanical scaling instead of hand scaling); engineering controls (benching, catch benches, fences, rockfall barrier); administrative controls (exclusion zones, training, inspection); personal protective equipment (helmets, boots) last (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns10', 2, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS10b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS10b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS10b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS10b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Ground vibration from blasting is controlled using the square-root scaled distance SD = D / sqrt(W), where D is the distance to the nearest house (m) and W is the maximum explosive charge fired in any one delay (kg). For a certain quarry, site tests show that a scaled distance of at least 50 m/kg^0.5 keeps the vibration below the accepted level.

a) Calculate the maximum charge per delay if the nearest house is 250 m away. (2 marks)', 'a) The scaled distance rule can be turned around to W = (D/SD)^2. For the house at 250 m, W = (250/50)^2 = 5^2 = 25 kg of explosive per delay.', null, '[{"point": "W = (D/SD)^2 = (250/50)^2 = 25 kg per delay (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Penn State, Limiting ground vibration: scaled distance = distance / square root of charge weight per delay https://courses.ems.psu.edu/mng230/node/875 ; US Bureau of Mines vibration studies https://stacks.cdc.gov/view/cdc/237543/cdc_237543_DS1.pdf (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns11', 1, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS11a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS11a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS11a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS11a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Ground vibration from blasting is controlled using the square-root scaled distance SD = D / sqrt(W), where D is the distance to the nearest house (m) and W is the maximum explosive charge fired in any one delay (kg). For a certain quarry, site tests show that a scaled distance of at least 50 m/kg^0.5 keeps the vibration below the accepted level.

b) What is the maximum charge per delay at a building 120 m away? (1 mark)', 'b) At 120 m, W = (120/50)^2 = 2.4^2 = 5.76 kg per delay, so the closer building severely limits the charge.', null, '[{"point": "W = (120/50)^2 = 5.76 kg per delay (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Penn State, Limiting ground vibration: scaled distance = distance / square root of charge weight per delay https://courses.ems.psu.edu/mng230/node/875 ; US Bureau of Mines vibration studies https://stacks.cdc.gov/view/cdc/237543/cdc_237543_DS1.pdf (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns11', 2, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS11b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS11b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Ground vibration from blasting is controlled using the square-root scaled distance SD = D / sqrt(W), where D is the distance to the nearest house (m) and W is the maximum explosive charge fired in any one delay (kg). For a certain quarry, site tests show that a scaled distance of at least 50 m/kg^0.5 keeps the vibration below the accepted level.

c) Name two ways to reduce the charge per delay without reducing the total blast size. (2 marks)', 'c) The total blast size can stay the same if the blast is divided into many small groups fired at different times, using millisecond delay detonators (surface and in-hole delays), by decking (separating the charge in a hole into parts with stemming or air gaps) and by firing the rows with delays between them. Each delay then contains only a small charge.', null, '[{"point": "Use delay detonators (millisecond delays) to split the blast into small groups, use decked charges with air or stemming, or smaller-diameter holes; more rows with shorter delays (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Penn State, Limiting ground vibration: scaled distance = distance / square root of charge weight per delay https://courses.ems.psu.edu/mng230/node/875 ; US Bureau of Mines vibration studies https://stacks.cdc.gov/view/cdc/237543/cdc_237543_DS1.pdf (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns11', 3, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS11c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS11c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS11c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS11c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The cross-sectional areas of a stockpile measured at five sections 20 m apart are [120, 150, 190, 140, 100] m2.

a) Calculate the volume by the average end area method. (2 marks)', 'a) By the average end area method, the volume between two sections is the mean of the two areas times the distance: 135 x 20 + 170 x 20 + 165 x 20 + 120 x 20. The total is 20 x 590 = 11,800 m3.', null, '[{"point": "V = spacing x sum of (A1 + A2)/2 for each pair = 20 x (135 + 170 + 165 + 120) = 11,800 m3 (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns12', 1, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS12a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS12a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS12a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS12a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The cross-sectional areas of a stockpile measured at five sections 20 m apart are [120, 150, 190, 140, 100] m2.

b) Calculate the volume by Simpson''s (prismoidal) rule for an odd number of sections. (2 marks)', 'b) Simpson''s rule for five sections with spacing d is V = (d/3)[A1 + 4(A2 + A4) + 2 A3 + A5] = (20/3)[120 + 4(150 + 140) + 2 x 190 + 100] = (20/3) x 1760 = 11,733 m3.', null, '[{"point": "V = (d/3)[A1 + 4(A2 + A4) + 2 A3 + A5] = (20/3)[120 + 4 x 290 + 2 x 190 + 100] = 11,733 m3 (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns12', 2, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS12b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS12b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS12b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS12b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The cross-sectional areas of a stockpile measured at five sections 20 m apart are [120, 150, 190, 140, 100] m2.

c) State which method is usually more accurate when the sections change smoothly, and the density needed to convert volume to tonnage. (1 mark)', 'c) When the area changes smoothly (like a curve), Simpson''s rule fits the shape better and is usually more accurate; the average end area method tends to give a slightly larger volume. To convert the volume into tonnes, multiply by the bulk density of the material in t/m3 (loose density for a stockpile).', null, '[{"point": "Simpson''s rule is usually closer to the true volume for smooth variation (average end area overestimates for convex shapes); multiply by bulk density in t/m3 (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns12', 3, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS12c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS12c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A small quarry project needs an investment of Nu. 500 lakh now (year 0). The net cash inflows (in Nu. lakh) in years 1 to 5 are [120, 150, 160, 160, 140]. The discount rate is 10 percent.

a) Calculate the net present value (NPV) of the project. (3 marks)', 'a) Each cash flow is divided by (1 + 0.10)^t. The present values (Nu. lakh) are year 0: -500.0, year 1: 109.1, year 2: 124.0, year 3: 120.2, year 4: 109.3, year 5: 86.9. The NPV is their sum, 49.5 lakh.', null, '[{"point": "PV of each year: -500.0, 109.1, 124.0, 120.2, 109.3, 86.9; NPV = 49.5 lakh (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns13', 1, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS13a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS13a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS13a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS13a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A small quarry project needs an investment of Nu. 500 lakh now (year 0). The net cash inflows (in Nu. lakh) in years 1 to 5 are [120, 150, 160, 160, 140]. The discount rate is 10 percent.

b) Calculate the simple (undiscounted) payback period. (1 mark)', 'b) The cumulative undiscounted inflows are 120, 270 and 430 at the end of years 1, 2 and 3. The investment of 500 is recovered during year 3: 2 + (500 - 270)/160 = 3.44 years.', null, '[{"point": "Cumulative inflow: 120, 270, 430, so payback is between year 2 and 3: 2 + (500 - 270)/160 = 3.44 years (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns13', 2, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS13b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS13b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A small quarry project needs an investment of Nu. 500 lakh now (year 0). The net cash inflows (in Nu. lakh) in years 1 to 5 are [120, 150, 160, 160, 140]. The discount rate is 10 percent.

c) Should the project be accepted on the NPV rule? (1 mark)', 'c) The NPV is positive (49.5 lakh), so on the NPV rule the project adds value and should be accepted. The result depends on the estimated prices, the royalty and the discount rate, so a sensitivity check is advisable.', null, '[{"point": "NPV is positive: accept on this criterion (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-ns13', 3, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NS13c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS13c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE: Production plan for a new stone quarry
A private company has obtained approval for a quartzite quarry on a hill slope with a flat top. The company plans to supply construction aggregate and needs a production plan, equipment list and operating schedule. You are the mining engineer preparing the plan. The quarry will work one shift of 8 hours a day. Use a rock density of 2.65 t/m3 (bank) and a swell of 40 percent.

The target is 800 tonnes per day. Calculate the bank volume and the loose volume to be excavated each day. How many working days a year would the quarry need to deliver 300,000 tonnes? (9 marks) (9 marks)', 'The daily bank volume is 800 t / 2.65 t/m3 = 302 m3. After blasting the rock swells by 40 percent, so the volume to be loaded and hauled is 302 x 1.4 = 423 m3. To produce 300,000 t at 800 t per day, the quarry needs 300,000/800 = 375 working days, which is more than the number of days available in a year (about 300 or fewer days after monsoon and holidays); therefore the daily rate must be raised or a second shift or machine is needed.', null, '[{"point": "Bank volume = 800/2.65 = 302 m3 (3 marks)", "marks": 3}, {"point": "Loose volume = 302 x (1 + 0.4) = 423 m3 (3 marks)", "marks": 3}, {"point": "Days = 300,000/800 = 375 working days; more than the usual year, so the target per day or the number of shifts must be changed (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-case1', 1, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NC1Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'NC1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'NC1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE: Production plan for a new stone quarry
A private company has obtained approval for a quartzite quarry on a hill slope with a flat top. The company plans to supply construction aggregate and needs a production plan, equipment list and operating schedule. You are the mining engineer preparing the plan. The quarry will work one shift of 8 hours a day. Use a rock density of 2.65 t/m3 (bank) and a swell of 40 percent.

Propose a bench design (height, width, face angle, number of benches) for a 60 m high hill, with reasons, and describe the development sequence from the top. (9 marks) (9 marks)', 'A bench height of about 6 to 10 m is chosen so that the drill and the excavator can work safely and the face can be inspected and scaled. A working bench needs room for the shovel and the trucks to turn, so it is at least 20 to 30 m wide, while final (safety) berms are left narrower, about 4 to 6 m wide, to catch rockfall. Faces in sound quartzite are planned at about 60 to 75 degrees, subject to the joint pattern, so the overall slope is flatter than the bench face because of the berms. A 60 m hill with 8 m benches has 7 or 8 benches. Work starts from the top and advances downward, with an access ramp at a gradient of about 8 to 10 percent, and every bench is graded and drained so that water does not flow over the face.', null, '[{"point": "Bench height 6 to 10 m, limited by the reach of the excavator and drill (safe and selective) (2 marks)", "marks": 2}, {"point": "Working bench wide enough for loader and trucks to work and turn (about 20 to 30 m); final berms 4 to 6 m (2 marks)", "marks": 2}, {"point": "Face angle 60 to 75 degrees in sound rock; overall slope flatter than the face because of berms; check with joint orientation (2 marks)", "marks": 2}, {"point": "Number: about 60/8 = 7 or 8 benches; start from the top, advance down, access ramp at 8 to 10 percent, drainage on each bench (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-case1', 2, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NC1Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'NC1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'NC1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE: Production plan for a new stone quarry
A private company has obtained approval for a quartzite quarry on a hill slope with a flat top. The company plans to supply construction aggregate and needs a production plan, equipment list and operating schedule. You are the mining engineer preparing the plan. The quarry will work one shift of 8 hours a day. Use a rock density of 2.65 t/m3 (bank) and a swell of 40 percent.

A wheel loader with a 2.5 m3 bucket (fill factor 0.85) has a cycle time of 40 seconds and works 50 minutes in each hour. Calculate its hourly loose output, the hours needed to load the daily loose volume, and the number of 12 m3 trucks required if each truck makes a round trip in 18 minutes at 83 percent efficiency, so that the loader is not kept waiting. (9 marks) (9 marks)', 'The loader fills 2.5 x 0.85 = 2.125 m3 per cycle and makes 3600/40 = 90 cycles per hour; with 50 productive minutes the output is 2.125 x 90 x 50/60 = 159 m3 per hour (loose). To load 423 m3 it needs 2.7 hours, which fits within the 8-hour shift. One truck carries 12 m3 and makes 60/18 = 3.33 trips per hour, so with 83 percent efficiency it moves 33.2 m3/h. The required hourly rate is 423/8 = 53 m3/h, which needs 1.59, so 2 trucks are required (and a spare is advisable).', null, '[{"point": "Loader output = 2.5 x 0.85 x (3600/40) x (50/60) = 159 m3/h (3 marks)", "marks": 3}, {"point": "Time to load 423 m3 = 423/159 = 2.7 h, within the shift of 8 h (2 marks)", "marks": 2}, {"point": "Truck output = (60/18) x 12 x 0.83 = 33.2 m3/h each (2 marks)", "marks": 2}, {"point": "Trucks = 423/8 h / 33.2 = 1.59, so 2 trucks (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-case1', 3, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NC1Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'NC1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'NC1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE: Production plan for a new stone quarry
A private company has obtained approval for a quartzite quarry on a hill slope with a flat top. The company plans to supply construction aggregate and needs a production plan, equipment list and operating schedule. You are the mining engineer preparing the plan. The quarry will work one shift of 8 hours a day. Use a rock density of 2.65 t/m3 (bank) and a swell of 40 percent.

Describe the drilling and blasting plan for the quarry: the hole pattern, explosive and initiation system, and the safety rules for the blast day. (9 marks) (9 marks)', 'The holes are drilled in a staggered pattern on the bench. As a guide the burden is about 25 to 40 times the hole diameter, spacing about 1.2 to 1.5 times burden, sub-drilling about 0.3 times burden and stemming about 0.7 times burden, and the exact figures are adjusted by trial blasts, looking at the fragmentation and the back-break. ANFO is used in dry holes and water-resistant bulk emulsion or packaged explosives in wet holes, with a stronger primer at the bottom. The holes are initiated by non-electric or electronic detonators with milliseconds delay between holes and rows, which reduces vibration and improves breakage. On the blast day, the danger zone is cleared and guarded, warning signals are given, only a licensed blaster fires the shot and then checks for misfires before anyone enters; explosives are kept in a secure magazine with a register, and the vibration and fly rock are monitored.', null, '[{"point": "Pattern: vertical or inclined holes, burden and spacing from the hole diameter and rock (for example burden about 25 to 40 times diameter), staggered pattern, sub-drilling about 0.3 times burden, stemming about 0.7 of burden (3 marks)", "marks": 3}, {"point": "Explosive: ANFO or bulk emulsion for dry/wet holes, packaged column charge near the toe; initiation with non-electric (NONEL) or electronic detonators with delays (3 marks)", "marks": 3}, {"point": "Blast-day safety: guard the danger zone, warning signals, evacuate, checked misfire procedure, only licensed blaster, secure magazine and records, monitor vibration and fly rock (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-case1', 4, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NC1Q4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'NC1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'NC1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE: Production plan for a new stone quarry
A private company has obtained approval for a quartzite quarry on a hill slope with a flat top. The company plans to supply construction aggregate and needs a production plan, equipment list and operating schedule. You are the mining engineer preparing the plan. The quarry will work one shift of 8 hours a day. Use a rock density of 2.65 t/m3 (bank) and a swell of 40 percent.

Explain how the quarry''s runoff, dust and noise would be managed in the first year of operation. (9 marks) (9 marks)', 'Runoff is managed by catch drains above the pit that divert clean water, graded benches and haul roads that drain to sediment ponds, and outlets protected against erosion; dumps are kept away from the stream. Dust is controlled by spraying water on the haul roads, at the crusher and loading points, by covering trucks and by speed limits; workers wear masks. Noise is reduced by working only in the day, maintaining silencers and keeping a distance from houses. The company measures the turbidity of discharged water, dust and vibration regularly, keeps records and corrects the problems found.', null, '[{"point": "Runoff: catch drains above the pit, benches graded, sediment pond before discharge, protected outlet, no dumping near stream (3 marks)", "marks": 3}, {"point": "Dust: water spray on haul road and crusher, covered trucks, speed limits, dust masks (3 marks)", "marks": 3}, {"point": "Noise and monitoring: working hours, silencers, distance to houses; regular monitoring of water quality, dust and vibration with records (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-case1', 5, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NC1Q5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'NC1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'NC1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE: A limestone mine feeding a cement plant
A proposed cement plant needs a steady supply of limestone from a nearby hill mine, 2 km from the plant. The company must decide on the mining method, the quality control and the transport, and must plan for the closure of the mine. The cement plant needs limestone feed containing at least 50 percent CaO on average.

Explain why quarry-type open-cast mining is most suitable here, and what geological and environmental information should be in the Final Mine Feasibility Study, including the mine plan. (9 marks) (9 marks)', 'The deposit is a limestone hill near the surface, so overburden is thin and the stripping ratio is low; open-cast benching is cheaper, gives better recovery and is safer than underground mining. Under the Mines and Minerals Management Act of Bhutan 1995, a Final Mine Feasibility Study must contain a mine plan, an environment management plan and a mine restoration plan. The study should also show the reserve and grade of the limestone from mapping, drilling and sampling, the geology, the hydrology and groundwater, the access, the market (the cement plant), the equipment, the costs and the revenue.', null, '[{"point": "Open-cast suits a hill deposit near the surface with low stripping ratio, lower cost and safer than underground (3 marks)", "marks": 3}, {"point": "FMFS content under the Mines and Minerals Management Act: mine plan, environment management plan and mine restoration plan (3 marks)", "marks": 3}, {"point": "Information: reserve and grade from drilling and sampling, geology map, hydrology, access, markets, economics (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Mines and Minerals Management Act of Bhutan 1995 (Final Mine Feasibility Study to include a Mine Plan, an Environment Management Plan and a Mine Restoration Plan) https://faolex.fao.org/en/documents/LEX-FAOC085137/mines-and-minerals-management-act-1995-btn-1995 ; https://oag.gov.bt/wp-content/uploads/2010/05/Mines and Minerals Management Act of Bhutan 1995(English version).pdf (search summary only)", "Source: Guidelines for Environmental Restoration Bond 2025 (bond is a security deposit to ensure reclamation and restoration on surrender, termination or expiry of a lease; refunded on DGM certification) https://www.informea.org/en/content/legislation/guidelines-environmental-restoration-bond-2025 ; Mines and Minerals Management Regulations 2022 https://www.informea.org/en/content/legislation/mines-and-minerals-management-regulations-2022 (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-case2', 1, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NC2Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'NC2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'NC2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE: A limestone mine feeding a cement plant
A proposed cement plant needs a steady supply of limestone from a nearby hill mine, 2 km from the plant. The company must decide on the mining method, the quality control and the transport, and must plan for the closure of the mine. The cement plant needs limestone feed containing at least 50 percent CaO on average.

Two benches supply limestone: bench A has 600 t/day at 55.0 percent CaO and bench B has 400 t/day at 47.0 percent CaO. Calculate the CaO content of the blend. What fraction of bench A must be mixed with bench B to reach exactly 50 percent, and what does the plant do if the blend is lower? (9 marks) (9 marks)', 'The weighted average grade is (55.0 x 600 + 47.0 x 400)/(600 + 400) = 51800/1000 = 51.8 percent CaO, which is above the minimum of 50 percent. To obtain exactly 50 percent, the fraction x of bench A satisfies x x 55.0 + (1 - x) x 47.0 = 50, so x = (50 - 47.0)/(55.0 - 47.0) = 0.38: about 38 percent from bench A and 62 percent from bench B. If the blend falls below the target, the share from the richer bench is raised, ore is stockpiled and blended before the crusher, other high-grade sources are added, and the feed is sampled regularly so that the plant is warned.', null, '[{"point": "Blend = (55.0 x 600 + 47.0 x 400)/(600 + 400) = 51.8 percent CaO, above the minimum (3 marks)", "marks": 3}, {"point": "Fraction of A for 50 percent: x = (50 - 47.0)/(55.0 - 47.0) = 0.38, so about 38 percent A and 62 percent B (3 marks)", "marks": 3}, {"point": "If low: increase the share of high-grade bench, add a high-grade source, stockpile and blend, sample regularly, or sweeten with a corrective material (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Mines and Minerals Management Act of Bhutan 1995 (Final Mine Feasibility Study to include a Mine Plan, an Environment Management Plan and a Mine Restoration Plan) https://faolex.fao.org/en/documents/LEX-FAOC085137/mines-and-minerals-management-act-1995-btn-1995 ; https://oag.gov.bt/wp-content/uploads/2010/05/Mines and Minerals Management Act of Bhutan 1995(English version).pdf (search summary only)", "Source: Guidelines for Environmental Restoration Bond 2025 (bond is a security deposit to ensure reclamation and restoration on surrender, termination or expiry of a lease; refunded on DGM certification) https://www.informea.org/en/content/legislation/guidelines-environmental-restoration-bond-2025 ; Mines and Minerals Management Regulations 2022 https://www.informea.org/en/content/legislation/mines-and-minerals-management-regulations-2022 (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-case2', 2, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NC2Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'NC2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'NC2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE: A limestone mine feeding a cement plant
A proposed cement plant needs a steady supply of limestone from a nearby hill mine, 2 km from the plant. The company must decide on the mining method, the quality control and the transport, and must plan for the closure of the mine. The cement plant needs limestone feed containing at least 50 percent CaO on average.

Compare a conveyor belt with trucks for taking the crushed limestone over the 2 km distance to the plant. Give the points that decide the choice. (9 marks) (9 marks)', 'A conveyor needs a large initial investment but has a low running cost, is continuous, uses less energy per tonne and creates less dust, noise and road traffic; it needs a stable alignment with moderate slope and a regular supply. Trucks have a low initial cost and are flexible, so they can serve several benches and change routes, but have higher fuel and labour cost per tonne, make dust on the road and add traffic risk. For a long mine life and a steady high tonnage over only 2 km, the conveyor often gives the lower cost per tonne and fewer environmental problems; for a short life, a small tonnage or a changing source, trucks are better. A cost per tonne comparison and the terrain decide the choice.', null, '[{"point": "Conveyor: high capital cost, low operating cost and energy, continuous, less dust and noise, little traffic, needs a steady alignment and slopes (not too steep) (3 marks)", "marks": 3}, {"point": "Trucks: low capital cost, flexible, can serve many benches, higher operating cost and fuel, road dust and accidents (3 marks)", "marks": 3}, {"point": "Decision: tonnage and life of mine (long life and steady rate favour conveyor), terrain, environmental limits near villages and river, cost per tonne comparison (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Mines and Minerals Management Act of Bhutan 1995 (Final Mine Feasibility Study to include a Mine Plan, an Environment Management Plan and a Mine Restoration Plan) https://faolex.fao.org/en/documents/LEX-FAOC085137/mines-and-minerals-management-act-1995-btn-1995 ; https://oag.gov.bt/wp-content/uploads/2010/05/Mines and Minerals Management Act of Bhutan 1995(English version).pdf (search summary only)", "Source: Guidelines for Environmental Restoration Bond 2025 (bond is a security deposit to ensure reclamation and restoration on surrender, termination or expiry of a lease; refunded on DGM certification) https://www.informea.org/en/content/legislation/guidelines-environmental-restoration-bond-2025 ; Mines and Minerals Management Regulations 2022 https://www.informea.org/en/content/legislation/mines-and-minerals-management-regulations-2022 (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-case2', 3, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NC2Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'NC2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'NC2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE: A limestone mine feeding a cement plant
A proposed cement plant needs a steady supply of limestone from a nearby hill mine, 2 km from the plant. The company must decide on the mining method, the quality control and the transport, and must plan for the closure of the mine. The cement plant needs limestone feed containing at least 50 percent CaO on average.

Describe the dust and noise controls for the crusher and the blasting at the mine, and the measures for the workers'' health. (9 marks) (9 marks)', 'Dust from the crusher is controlled by water sprays, enclosing the crusher and the transfer points, dust collectors, and by sprinkling and paving the haul road. Noise is reduced by silencers and enclosures on the machines, by limiting working hours and by planning blasts so that delays reduce the noise and vibration; people living nearby are told of the blasting time. The workers wear dust masks and ear protection, have medical examinations to detect dust diseases such as silicosis early, receive training, and have drinking water and a rest area.', null, '[{"point": "Dust: water spray, enclosure of crusher and transfer points, dust collectors, paved road and sprinklers (3 marks)", "marks": 3}, {"point": "Noise/blast: silencers, enclosures, blast timing, delay detonators, distance; neighbours informed (3 marks)", "marks": 3}, {"point": "Health: masks, ear protection, medical checks for silicosis, training, drinking water and rest area (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Mines and Minerals Management Act of Bhutan 1995 (Final Mine Feasibility Study to include a Mine Plan, an Environment Management Plan and a Mine Restoration Plan) https://faolex.fao.org/en/documents/LEX-FAOC085137/mines-and-minerals-management-act-1995-btn-1995 ; https://oag.gov.bt/wp-content/uploads/2010/05/Mines and Minerals Management Act of Bhutan 1995(English version).pdf (search summary only)", "Source: Guidelines for Environmental Restoration Bond 2025 (bond is a security deposit to ensure reclamation and restoration on surrender, termination or expiry of a lease; refunded on DGM certification) https://www.informea.org/en/content/legislation/guidelines-environmental-restoration-bond-2025 ; Mines and Minerals Management Regulations 2022 https://www.informea.org/en/content/legislation/mines-and-minerals-management-regulations-2022 (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-case2', 4, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NC2Q4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'NC2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'NC2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE: A limestone mine feeding a cement plant
A proposed cement plant needs a steady supply of limestone from a nearby hill mine, 2 km from the plant. The company must decide on the mining method, the quality control and the transport, and must plan for the closure of the mine. The cement plant needs limestone feed containing at least 50 percent CaO on average.

Prepare an outline of the closure plan for the mine and say how the bond for restoration works. (9 marks) (9 marks)', 'At closure, the plant and buildings are removed, the benches and the dump slopes are reshaped to stable angles, topsoil is spread and local species are planted, the drains are completed so that the area does not erode, and any dangerous high faces are fenced or benched. The best practice is progressive restoration, in which worked-out areas are restored during the life of the mine, with monitoring for some years after closure. A lessee also deposits an environmental restoration bond. This is a security deposit that is used to carry out the restoration if the lessee fails to do so, and is returned to the lessee after the Department of Geology and Mines certifies that the restoration is complete.', null, '[{"point": "Closure: remove structures, reshape benches and slopes to stable angles, spread topsoil, plant native species, drain water, fence dangerous faces (3 marks)", "marks": 3}, {"point": "Progressive restoration during the mine life and monitoring after closure (3 marks)", "marks": 3}, {"point": "Environmental restoration bond: a security deposit from the lessee to cover reclamation if the lessee fails; refunded after certification by the Department of Geology and Mines (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Mines and Minerals Management Act of Bhutan 1995 (Final Mine Feasibility Study to include a Mine Plan, an Environment Management Plan and a Mine Restoration Plan) https://faolex.fao.org/en/documents/LEX-FAOC085137/mines-and-minerals-management-act-1995-btn-1995 ; https://oag.gov.bt/wp-content/uploads/2010/05/Mines and Minerals Management Act of Bhutan 1995(English version).pdf (search summary only)", "Source: Guidelines for Environmental Restoration Bond 2025 (bond is a security deposit to ensure reclamation and restoration on surrender, termination or expiry of a lease; refunded on DGM certification) https://www.informea.org/en/content/legislation/guidelines-environmental-restoration-bond-2025 ; Mines and Minerals Management Regulations 2022 https://www.informea.org/en/content/legislation/mines-and-minerals-management-regulations-2022 (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-case2', 5, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NC2Q5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'NC2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'NC2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE: Rockfall accident in a quarry
At 10:30 on a monsoon morning, a rock about one cubic metre in size fell from the upper bench of a quarry and struck a loader operator working at the toe of the face. The operator was seriously injured. The face had been blasted three days earlier. Work was stopped, and you are the mine manager asked to deal with the situation.

List the immediate actions that the mine manager should take in the first hours after the accident, including the duty to inform the authorities. (9 marks) (9 marks)', 'The first duty is to the injured person: work in the area is stopped, first aid is given and an ambulance is called, with someone sent along to the hospital. The area under the face is barricaded and nobody is allowed to enter until the remaining loose rock has been checked, and the scene is photographed and left as it is for the investigation. The accident must then be reported without delay to the regulator, the Department of Geology and Mines, and to the company management, in the form and within the time required by the mining rules in force, and the family of the worker is informed. An investigation team is formed.', null, '[{"point": "Stop work in the area, give first aid, call ambulance and transport to hospital (3 marks)", "marks": 3}, {"point": "Secure the scene (barricade the face, preserve evidence, photographs) and make the area safe from further falls (3 marks)", "marks": 3}, {"point": "Inform the regulator (Department of Geology and Mines) and the company management and the family as required by the rules; start an investigation team (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-case3', 1, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NC3Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'NC3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'NC3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC3Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE: Rockfall accident in a quarry
At 10:30 on a monsoon morning, a rock about one cubic metre in size fell from the upper bench of a quarry and struck a loader operator working at the toe of the face. The operator was seriously injured. The face had been blasted three days earlier. Work was stopped, and you are the mine manager asked to deal with the situation.

Describe how you would investigate the cause of the accident and name the likely causes and the contributing factors. (9 marks) (9 marks)', 'The investigation team interviews the operator (if possible), the witnesses and the supervisor, and checks the blast records, the daily face inspection records, the rainfall of the previous days, the training and supervision records and the condition of the machine and the safety equipment. The likely immediate cause is loose rock left on the face after the blast, weakened by the monsoon rain and the joints; contributing factors are no scaling or inspection of the face, and work under the face by the loader. The root causes are found with the repeated ''why'' method or a fishbone diagram and usually include weak inspection and supervision systems and poor planning of work around the face.', null, '[{"point": "Method: interview the witnesses, check the blast record, face inspection, rainfall, supervision and training records, equipment and PPE (3 marks)", "marks": 3}, {"point": "Likely causes: loose rock left after blasting; weakened by monsoon rain and joints; no scaling or inspection; machine working at the toe of an unstable face (3 marks)", "marks": 3}, {"point": "Root causes: weak inspection system, poor planning of work, supervisory failure; use of the ''why'' method or a fishbone diagram (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-case3', 2, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NC3Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'NC3Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'NC3Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC3Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE: Rockfall accident in a quarry
At 10:30 on a monsoon morning, a rock about one cubic metre in size fell from the upper bench of a quarry and struck a loader operator working at the toe of the face. The operator was seriously injured. The face had been blasted three days earlier. Work was stopped, and you are the mine manager asked to deal with the situation.

The quarry worked 400,000 man-hours in the last year, with this accident (50 working days lost so far) as the only lost-time injury. Calculate the lost-time injury frequency rate and the severity rate, and explain why these rates alone are not a good measure of safety in a small quarry. (9 marks) (9 marks)', 'The frequency rate is the number of lost-time injuries per million man-hours: 1 x 1,000,000/400,000 = 2.5. The severity rate is the days lost per million man-hours: 50 x 1,000,000/400,000 = 125. In a small quarry the number of hours is small and the injuries are few, so one event changes the rates a lot, and they say nothing about near misses or hazards that did not hurt anyone. Leading indicators, such as the number of face inspections completed, near-miss reports, training sessions and corrective actions closed, should be followed with the rates.', null, '[{"point": "LTIFR = 1 x 1,000,000/400,000 = 2.5 (3 marks)", "marks": 3}, {"point": "Severity rate = 50 x 1,000,000/400,000 = 125 days per million man-hours (3 marks)", "marks": 3}, {"point": "Small numbers: one event changes the rate a lot, near misses are not counted; use leading indicators (inspections done, near-miss reports, training) too (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-case3', 3, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NC3Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'NC3Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'NC3Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC3Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE: Rockfall accident in a quarry
At 10:30 on a monsoon morning, a rock about one cubic metre in size fell from the upper bench of a quarry and struck a loader operator working at the toe of the face. The operator was seriously injured. The face had been blasted three days earlier. Work was stopped, and you are the mine manager asked to deal with the situation.

Prepare a risk assessment for the work below the benches and list the corrective and preventive actions to be put in place. (9 marks) (9 marks)', 'The risk assessment lists the hazard (rockfall from the bench), the people exposed (loader operators and labourers at the toe), the likelihood (high after blasting and heavy rain) and the consequence (death or serious injury), and gives the risk a rating on a risk matrix, which here is high. The controls follow the hierarchy: nobody works under a face that has not been inspected and scaled; mechanical scaling is done after every blast and after heavy rain; catch berms, fences and a safe distance are provided; machines work at a safe standoff and with protected cabins. Each action has a named person and a date, and the assessment is reviewed after changes in the work or after any incident.', null, '[{"point": "Hazard, who is harmed, likelihood and consequence, risk rating on a matrix (3 marks)", "marks": 3}, {"point": "Controls by the hierarchy: no work below an unscaled face; mechanical scaling after every blast; catch berms and fence; safe distance; rain-triggered inspection (3 marks)", "marks": 3}, {"point": "Assign responsibility and dates; review after changes (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-case3', 4, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NC3Q4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'NC3Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'NC3Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC3Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE: Rockfall accident in a quarry
At 10:30 on a monsoon morning, a rock about one cubic metre in size fell from the upper bench of a quarry and struck a loader operator working at the toe of the face. The operator was seriously injured. The face had been blasted three days earlier. Work was stopped, and you are the mine manager asked to deal with the situation.

Describe the safety management system and training that you will introduce to prevent a repeat, including emergency preparedness. (9 marks) (9 marks)', 'A written safety policy is put in place with a named safety officer, a daily toolbox talk before work, a schedule of face inspections by a competent person and a permit to work near faces. All workers and supervisors are trained, a number of them in first aid, and the use of PPE is checked. An emergency plan lists the first-aid facilities, the vehicle that is always available, the telephone numbers of the hospital and the authorities, and rescue drills are held. All accidents and near misses are recorded and discussed at regular review meetings so that the lessons are applied.', null, '[{"point": "Safety policy, safety officer, daily toolbox talks, inspection schedule, permit to work near faces (3 marks)", "marks": 3}, {"point": "Training for workers and supervisors, first-aid trained persons, PPE use and checking (3 marks)", "marks": 3}, {"point": "Emergency plan: first-aid box, vehicle on site, hospital contacts, drills; accident register and review meetings (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-case3', 5, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NC3Q5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'NC3Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'NC3Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC3Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE: Environmental management and restoration of a river-bank quarry
A quarry extracts sand and gravel from a terrace beside a river. The Dzongkhag has received complaints about muddy water in the river, dust on the road and the loss of farmland. The company must submit an environment management plan and a mine restoration plan before its lease is renewed. The worked-out area to be restored is 5 hectares.

List the environmental impacts of the quarry, and the monitoring that should be done, with the parameters and frequency. (9 marks) (9 marks)', 'The main impacts are muddy water and siltation of the river, erosion of the bank and a change in the river channel, dust and noise, traffic on the village road, loss of farmland and habitat, and damage to the landscape. The company must monitor the turbidity or suspended solids of the river upstream and downstream of the quarry, the dust at the road and the village, and the noise, and the vibration where blasting is used. Samples are taken regularly, for example monthly in the dry season and weekly in the monsoon and after heavy rain, the results are recorded and reported to the authorities, and any value above the limit leads to action.', null, '[{"point": "Impacts: turbidity and siltation of river, bank erosion, change of channel, dust, noise, loss of farmland and habitat, traffic, landscape (3 marks)", "marks": 3}, {"point": "Monitoring: water turbidity/suspended solids upstream and downstream, dust, noise, vibration if blasting (3 marks)", "marks": 3}, {"point": "Frequency and records: monthly in dry season, weekly in monsoon and after heavy rain; results kept and reported (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Guidelines for Environmental Restoration Bond 2025 (bond is a security deposit to ensure reclamation and restoration on surrender, termination or expiry of a lease; refunded on DGM certification) https://www.informea.org/en/content/legislation/guidelines-environmental-restoration-bond-2025 ; Mines and Minerals Management Regulations 2022 https://www.informea.org/en/content/legislation/mines-and-minerals-management-regulations-2022 (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-case4', 1, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NC4Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'NC4Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'NC4Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC4Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE: Environmental management and restoration of a river-bank quarry
A quarry extracts sand and gravel from a terrace beside a river. The Dzongkhag has received complaints about muddy water in the river, dust on the road and the loss of farmland. The company must submit an environment management plan and a mine restoration plan before its lease is renewed. The worked-out area to be restored is 5 hectares.

Describe the measures to prevent the river from being polluted and the bank from eroding, and to keep a safe distance from the river. (9 marks) (9 marks)', 'A strip next to the river bank is left undisturbed, and no excavation is done close to the bank or deeper than the permitted level, so that the river does not shift towards the pit. Wash water and runoff pass through settling ponds before they reach the river, and nothing is discharged directly. The bank is protected with vegetation, a stone revetment or gabions, and the amount of material extracted is limited to what the river brings in each year so that the river bed does not fall.', null, '[{"point": "Buffer: leave an undisturbed strip next to the river bank and do not excavate below the water level or near the bank (3 marks)", "marks": 3}, {"point": "Settling ponds and drains: wash water goes to sediment ponds; no direct discharge; (3 marks)", "marks": 3}, {"point": "Bank protection: vegetation, stone revetment/gabions, limit the extraction rate to the replenishment of the river (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Guidelines for Environmental Restoration Bond 2025 (bond is a security deposit to ensure reclamation and restoration on surrender, termination or expiry of a lease; refunded on DGM certification) https://www.informea.org/en/content/legislation/guidelines-environmental-restoration-bond-2025 ; Mines and Minerals Management Regulations 2022 https://www.informea.org/en/content/legislation/mines-and-minerals-management-regulations-2022 (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-case4', 2, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NC4Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'NC4Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'NC4Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC4Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE: Environmental management and restoration of a river-bank quarry
A quarry extracts sand and gravel from a terrace beside a river. The Dzongkhag has received complaints about muddy water in the river, dust on the road and the loss of farmland. The company must submit an environment management plan and a mine restoration plan before its lease is renewed. The worked-out area to be restored is 5 hectares.

Calculate the quantity of topsoil to be stored and later spread over the 5 ha at a depth of 15 cm, and the number of tree saplings needed at 2 m x 2 m spacing. Describe how the topsoil should be handled. (9 marks) (9 marks)', 'The topsoil volume is area x depth = 5 x 10,000 m2 x 0.15 m = 7,500 m3. The number of saplings at 2 m x 2 m (4 m2 per plant) is 50,000/4 = 12,500, and about 10 to 20 percent extra should be raised to replace the plants that die. The topsoil is stripped before the excavation and stored separately from the subsoil in low heaps (lower than about 2 m, so that the biological activity is kept), protected with grass or a cover against erosion and drained; it is spread over the restored surface as soon as possible and not driven over by heavy machines, to avoid compaction.', null, '[{"point": "Topsoil volume = 5 x 10,000 x 0.15 = 7,500 m3 (3 marks)", "marks": 3}, {"point": "Saplings = 50,000/(2 x 2) = 12,500 (plus about 10 to 20 percent for replacement) (3 marks)", "marks": 3}, {"point": "Handling: strip and store separately in low heaps (under 2 m), protect from erosion with grass, drain, avoid compaction, spread within a short time (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Guidelines for Environmental Restoration Bond 2025 (bond is a security deposit to ensure reclamation and restoration on surrender, termination or expiry of a lease; refunded on DGM certification) https://www.informea.org/en/content/legislation/guidelines-environmental-restoration-bond-2025 ; Mines and Minerals Management Regulations 2022 https://www.informea.org/en/content/legislation/mines-and-minerals-management-regulations-2022 (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-case4', 3, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NC4Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'NC4Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'NC4Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC4Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE: Environmental management and restoration of a river-bank quarry
A quarry extracts sand and gravel from a terrace beside a river. The Dzongkhag has received complaints about muddy water in the river, dust on the road and the loss of farmland. The company must submit an environment management plan and a mine restoration plan before its lease is renewed. The worked-out area to be restored is 5 hectares.

Prepare the outline of the mine restoration plan: final land use, earthworks, planting and maintenance, and the schedule. (9 marks) (9 marks)', 'The final land use is agreed with the Gewog and the landowners: for example, farmland where the terrace is again level, forest on the steep parts, and a pond where water collects. The earthworks reshape the pit and the dumps to stable slopes, restore the drainage, remove all scrap and equipment, and spread the stored topsoil. Suitable native trees and grasses are planted at the start of the monsoon and are fertilised and watered if needed, protected from grazing and replaced if they die, for about three to five years. The plan gives the schedule, the cost and the person responsible for each task, restores worked-out areas progressively, and includes monitoring after the work.', null, '[{"point": "Final land use chosen with the community (farmland, forest, pond) (2 marks)", "marks": 2}, {"point": "Earthworks: fill or grade the pit to stable slopes, drains, remove debris, return topsoil (3 marks)", "marks": 3}, {"point": "Planting of suitable native species, fertiliser as needed, watering, protection from grazing, replacing dead plants for 3 to 5 years (2 marks)", "marks": 2}, {"point": "Schedule and cost, responsible persons, progressive restoration and monitoring (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Guidelines for Environmental Restoration Bond 2025 (bond is a security deposit to ensure reclamation and restoration on surrender, termination or expiry of a lease; refunded on DGM certification) https://www.informea.org/en/content/legislation/guidelines-environmental-restoration-bond-2025 ; Mines and Minerals Management Regulations 2022 https://www.informea.org/en/content/legislation/mines-and-minerals-management-regulations-2022 (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-case4', 4, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NC4Q4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'NC4Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'NC4Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC4Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE: Environmental management and restoration of a river-bank quarry
A quarry extracts sand and gravel from a terrace beside a river. The Dzongkhag has received complaints about muddy water in the river, dust on the road and the loss of farmland. The company must submit an environment management plan and a mine restoration plan before its lease is renewed. The worked-out area to be restored is 5 hectares.

Explain the purpose of the environmental restoration bond and how the company''s restoration plan is linked to it. (9 marks) (9 marks)', 'The environmental restoration bond is a security deposit that the lessee gives to the government so that there is money to restore the mined area when the lease is surrendered, terminated or has expired. If the lessee does not carry out the restoration, the authority uses the deposit to pay for the work. The restoration plan, with its earthwork, planting and monitoring costs, is the basis on which the bond is set and reviewed; when the Department of Geology and Mines certifies that the required restoration has been done, the bond is refunded. (The exact amount is decided by the formula and rules of the current regulations, which should be consulted.)', null, '[{"point": "Bond is a security deposit from the lessee that ensures that restoration is done at surrender, termination or expiry of the lease (3 marks)", "marks": 3}, {"point": "If the lessee fails, the authority uses the bond to pay for the reclamation (3 marks)", "marks": 3}, {"point": "Linkage: the cost estimate in the restoration plan supports the bond amount; the bond is refunded after the Department of Geology and Mines certifies the work (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mining'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 9,
    972, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Guidelines for Environmental Restoration Bond 2025 (bond is a security deposit to ensure reclamation and restoration on surrender, termination or expiry of a lease; refunded on DGM certification) https://www.informea.org/en/content/legislation/guidelines-environmental-restoration-bond-2025 ; Mines and Minerals Management Regulations 2022 https://www.informea.org/en/content/legislation/mines-and-minerals-management-regulations-2022 (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mining): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-miningnew2-case4', 5, null, null, (select id from public.specialisations where code = 'mining'), null)
  returning id
)
insert into me_q select 'NC4Q5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.5, 1 from me_q where key = 'NC4Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'NC4Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC4Q5';
commit;

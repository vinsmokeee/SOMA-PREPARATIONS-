-- ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'instrumentation-and-control-engineering', 'Instrumentation and Control Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'instrumentation-control-engineering') is null then raise exception 'unknown specialisation instrumentation-control-engineering'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Thermocouples.

a) Explain the Seebeck effect and why cold-junction compensation is needed. (2 marks)', 'a) When two dissimilar metals are joined to make a loop with the two junctions at different temperatures, an emf is produced that depends on the metals and on the temperature difference (Seebeck effect). The tables assume the reference (cold) junction is at 0 degC. In practice the junction at the instrument terminals is at room temperature, so the voltage read is smaller than the table value; cold-junction compensation measures the terminal temperature (with an RTD or thermistor) and adds the corresponding emf.', null, '[{"point": "Seebeck: emf produced when two dissimilar metals joined at two junctions are at different temperatures; emf depends on the temperature difference of the junctions (1 mark)", "marks": 1}, {"point": "Compensation: the instrument terminals are not at 0 degC, so the reading is low by the emf of the cold junction temperature; it is added electronically/ by an RTD or thermistor at the terminals (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Note: the type K emf values (16.40 mV at 400 degC, 1.00 mV at 25 degC, reference 0 degC) are supplied as data in the stem; they are close to the NIST ITS-90 table but were not confirmed on the web in this session."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns1', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS1a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Thermocouples.

b) A type K thermocouple measures a furnace. Taking the table values (reference 0 degC) 16.40 mV at 400 degC and 1.00 mV at 25 degC, find the voltage the instrument sees when the measuring junction is at 400 degC and the connecting terminals (cold junction) are at 25 degC, and the compensation voltage to be added. (3 marks)', 'b) The emf produced is E(400) - E(25) = 16.40 - 1.00 = 15.40 mV. The compensation circuit adds the 1.00 mV that corresponds to 25 degC, giving 16.40 mV, which the instrument converts to 400 degC.', null, '[{"point": "Measured emf = 16.40 - 1.00 = 15.40 mV (law of intermediate temperatures)", "marks": 1.5}, {"point": "Compensation voltage = 1.00 mV, so total 16.40 mV gives 400 degC", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Note: the type K emf values (16.40 mV at 400 degC, 1.00 mV at 25 degC, reference 0 degC) are supplied as data in the stem; they are close to the NIST ITS-90 table but were not confirmed on the web in this session."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns1', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS1b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A strain gauge has a nominal resistance of 350 ohm and a gauge factor of 2.0. It is used in a quarter bridge with an excitation of 5 V.

a) Find the change in resistance for a strain of 1000 microstrain. (1.5 marks)', 'a) The relative change in resistance is GF x strain = 2.0 x 0.001 = 0.002, so dR = 0.002 x 350 = 0.70 ohm.', null, '[{"point": "dR = GF x strain x R = 2 x 0.001 x 350 = 0.70 ohm", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns2', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS2a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A strain gauge has a nominal resistance of 350 ohm and a gauge factor of 2.0. It is used in a quarter bridge with an excitation of 5 V.

b) Find the bridge output voltage (output = excitation x GF x strain/4). (1.5 marks)', 'b) For a quarter bridge Vout = Vex x GF x strain/4 = 5 x 2.0 x 0.001/4 = 2.5 mV.', null, '[{"point": "Vout = 5 x 2 x 0.001/4 = 2.5 mV", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns2', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS2b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A strain gauge has a nominal resistance of 350 ohm and a gauge factor of 2.0. It is used in a quarter bridge with an excitation of 5 V.

c) Why are strain gauges used in bridges, and how does a half bridge help with temperature effects? (2 marks)', 'c) The change is very small compared with 350 ohm, so a Wheatstone bridge is used: it balances out the constant resistance and gives a voltage proportional to the change, which an amplifier can then raise. In a half bridge a second gauge (a dummy gauge, or one on the opposite face) is placed in the adjacent arm; temperature changes both gauges equally and cancels in the bridge, while the load-strain adds (increasing the output).', null, '[{"point": "The bridge converts the small resistance change to a voltage and removes the large constant part; gauges in adjacent arms experience the same temperature change so their effects cancel", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns2', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS2c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A differential-pressure transmitter measures flow across an orifice plate and is calibrated 0-250 mbar for 0-100 m3/h.

a) State the relationship between flow and differential pressure. (1 mark)', 'a) Q is proportional to sqrt(dP), because the pressure drop is the energy used to give the fluid the velocity through the restriction.', null, '[{"point": "Flow is proportional to the square root of the differential pressure", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns3', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS3a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A differential-pressure transmitter measures flow across an orifice plate and is calibrated 0-250 mbar for 0-100 m3/h.

b) Find the flow when the differential pressure is 90 mbar. (1.5 marks)', 'b) Q = 100 x sqrt(90/250) = 100 x 0.6 = 60 m3/h.', null, '[{"point": "Q = 100 x sqrt(90/250) = 60 m3/h", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns3', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS3b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A differential-pressure transmitter measures flow across an orifice plate and is calibrated 0-250 mbar for 0-100 m3/h.

c) Find the output current (4-20 mA) of the transmitter at that moment with and without a square-root extractor. (2.5 marks)', 'c) A plain DP transmitter gives a current linear in pressure: 4 + 16 x (90/250) = 9.76 mA. With a square-root extractor (in the transmitter or the controller) the signal becomes linear in flow: 4 + 16 x (60/100) = 13.6 mA.', null, '[{"point": "Without extraction: 4 + 16 x 90/250 = 9.76 mA", "marks": 1}, {"point": "With square-root extraction: 4 + 16 x 60/100 = 13.6 mA (linear in flow)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns3', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS3c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A closed tank holds an oil of density 850 kg/m3 up to a maximum level of 4 m. A pressure transmitter at the bottom measures the level (g = 9.81 m/s2).

a) Find the transmitter range in kPa for 0-4 m. (1.5 marks)', 'a) Pressure = rho g h = 850 x 9.81 x 4 = 33,354 Pa = 33.35 kPa, so the span is 33.35 kPa.', null, '[{"point": "850 x 9.81 x 4 = 33.35 kPa (span 0 to 33.35 kPa)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns4', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS4a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A closed tank holds an oil of density 850 kg/m3 up to a maximum level of 4 m. A pressure transmitter at the bottom measures the level (g = 9.81 m/s2).

b) Find the output in mA when the level is 2.5 m. (1.5 marks)', 'b) A level of 2.5 m is 2.5/4 = 62.5 % of span, so the current is 4 + 16 x 0.625 = 14 mA.', null, '[{"point": "2.5 m is 62.5 % of span: 4 + 16 x 0.625 = 14 mA", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns4', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS4b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A closed tank holds an oil of density 850 kg/m3 up to a maximum level of 4 m. A pressure transmitter at the bottom measures the level (g = 9.81 m/s2).

c) The transmitter is mounted 0.5 m below the bottom tap. Find the zero elevation (suppression) to be set. (2 marks)', 'c) The transmitter also sees the liquid-filled impulse line 0.5 m high, giving an extra 850 x 9.81 x 0.5 = 4.17 kPa even when the tank is empty; the zero is suppressed (raised) by 4.17 kPa, so the calibrated range is 4.17 kPa (4 mA) to 37.52 kPa (20 mA), keeping the same span.', null, '[{"point": "Elevation head = 850 x 9.81 x 0.5 = 4.17 kPa; range becomes 4.17 to 37.52 kPa", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns4', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS4c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The linear variable differential transformer (LVDT).

a) Describe its construction and working principle. (3 marks)', 'a) An LVDT has a central primary winding fed with AC and two identical secondary windings, one on each side, connected in series opposition (so their voltages subtract). A soft-iron core attached to the moving part slides inside the former. With the core centred, the two secondary voltages are equal and the net output is zero (the null position). When the core moves, one secondary is linked more strongly than the other, and the output voltage is proportional to the displacement over the working range.', null, '[{"point": "Primary coil between two identical secondary coils wound on a former, a movable ferromagnetic core inside; AC excitation of the primary; secondaries connected in series opposition; core position changes the coupling", "marks": 2}, {"point": "At the centre, the output is zero (null); displacement gives output proportional to it", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns5', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS5a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The linear variable differential transformer (LVDT).

b) State two advantages of an LVDT. (1 mark)', 'b) There is no sliding contact, so no friction or wear, and it has high resolution and good linearity; it is rugged and has a long life.', null, '[{"point": "Any two: frictionless, high resolution, ruggedness, infinite life, good linearity (0.5 mark each)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns5', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS5b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS5b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The linear variable differential transformer (LVDT).

c) How does the output show the direction of displacement? (1 mark)', 'c) The output is in phase with the excitation for displacement on one side of null and 180 degrees out of phase for the other side; a phase-sensitive demodulator converts this to a signed DC voltage.', null, '[{"point": "The phase of the output (0 or 180 degrees relative to the excitation) tells the direction", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns5', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS5c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS5c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'An operational amplifier is wired as an inverting amplifier with an input resistor of 10 kohm and a feedback resistor of 100 kohm.

a) Find the voltage gain. (1 mark)', 'a) For the inverting amplifier the gain is -Rf/Rin = -100 kohm/10 kohm = -10.', null, '[{"point": "Gain = -Rf/Rin = -100/10 = -10", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns6', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS6a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS6a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'An operational amplifier is wired as an inverting amplifier with an input resistor of 10 kohm and a feedback resistor of 100 kohm.

b) Find the output voltage for an input of 0.35 V. (1 mark)', 'b) Vout = -10 x 0.35 = -3.5 V.', null, '[{"point": "Vout = -10 x 0.35 = -3.5 V", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns6', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS6b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS6b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'An operational amplifier is wired as an inverting amplifier with an input resistor of 10 kohm and a feedback resistor of 100 kohm.

c) Why is an instrumentation amplifier preferred for amplifying the small signal of a bridge sensor? (3 marks)', 'c) A bridge gives a small differential signal on top of a large common-mode voltage (and picks up noise on the leads). An instrumentation amplifier (three op-amps) has a very high input impedance, so it does not load the bridge; a high common-mode rejection ratio, so noise common to both inputs is removed; and its gain is set by a single resistor, with matched internal resistors keeping the stability.', null, '[{"point": "High input impedance, high CMRR (rejects noise common to both leads), gain set by a single resistor, differential input (3 marks, 1 each)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns6', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS6c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS6c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS6c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS6c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 12-bit analogue-to-digital converter (ADC) has an input range of 0-10 V and is used to read a temperature sensor whose output is 0-10 V for 0-100 degC.

a) Find the resolution (size of one least significant bit) in mV. (1.5 marks)', 'a) 12 bits give 2^12 = 4096 steps, so one LSB = 10 V/4096 = 2.44 mV.', null, '[{"point": "10 V/4096 = 2.44 mV", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns7', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS7a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS7a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS7a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 12-bit analogue-to-digital converter (ADC) has an input range of 0-10 V and is used to read a temperature sensor whose output is 0-10 V for 0-100 degC.

b) Find the temperature resolution. (1 mark)', 'b) Since 10 V corresponds to 100 degC, 1 LSB corresponds to 100/4096 = 0.0244 degC.', null, '[{"point": "100 degC/4096 = 0.0244 degC", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns7', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS7b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS7b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A 12-bit analogue-to-digital converter (ADC) has an input range of 0-10 V and is used to read a temperature sensor whose output is 0-10 V for 0-100 degC.

c) State the sampling theorem and the minimum sampling rate for a signal with highest frequency component 200 Hz. (2.5 marks)', 'c) The sampling theorem says that a signal must be sampled at a rate greater than twice its highest frequency component to be reconstructed without loss (otherwise aliasing occurs). For 200 Hz the minimum rate is 400 samples per second; in practice an anti-aliasing low-pass filter and a rate several times higher are used.', null, '[{"point": "Sampling rate must exceed twice the highest signal frequency (Nyquist) to avoid aliasing", "marks": 1.5}, {"point": "Minimum = 2 x 200 = 400 samples/s (in practice higher, with an anti-aliasing filter)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns7', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS7c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS7c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS7c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS7c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In a closed-loop (ultimate gain) test of a process, sustained oscillation occurs at a controller gain Ku = 4 with an oscillation period Pu = 20 s.

a) Using the Ziegler-Nichols closed-loop rules (P: Kp = 0.5 Ku; PI: Kp = 0.45 Ku, Ti = Pu/1.2; PID: Kp = 0.6 Ku, Ti = Pu/2, Td = Pu/8) find the PID settings. (2 marks)', 'a) PID: Kp = 0.6 x 4 = 2.4, Ti = Pu/2 = 10 s, Td = Pu/8 = 2.5 s.', null, '[{"point": "Kp = 0.6 x 4 = 2.4; Ti = 10 s; Td = 2.5 s", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns8', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS8a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS8a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS8a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS8a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In a closed-loop (ultimate gain) test of a process, sustained oscillation occurs at a controller gain Ku = 4 with an oscillation period Pu = 20 s.

b) Find the PI settings. (1 mark)', 'b) PI: Kp = 0.45 x 4 = 1.8, Ti = Pu/1.2 = 16.7 s.', null, '[{"point": "Kp = 0.45 x 4 = 1.8; Ti = 20/1.2 = 16.7 s", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns8', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS8b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS8b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In a closed-loop (ultimate gain) test of a process, sustained oscillation occurs at a controller gain Ku = 4 with an oscillation period Pu = 20 s.

c) State two disadvantages of this tuning method. (2 marks)', 'c) The method needs the loop to be pushed to the edge of instability, which is risky or not allowed in many plants, may take a long time on slow processes and cannot be used on unstable or integrating processes; the settings also give a fairly oscillatory (quarter-amplitude decay) response, so they usually need detuning.', null, '[{"point": "Any two: needs the loop to be driven to sustained oscillation (risky), gives aggressive/ oscillatory response (quarter-amplitude decay), not suitable for integrating or unstable processes, time-consuming for slow loops (1 mark each)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns8', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS8c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS8c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS8c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS8c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The temperature of a bath is measured with a sensor-and-well system that behaves as a first-order system with time constant 30 s. The bath temperature is suddenly raised by 10 degC.

a) Write the response equation of the indicated temperature rise. (1 mark)', 'a) For a step change of 10 degC, y(t) = 10 [1 - e^(-t/30)] degC.', null, '[{"point": "y(t) = 10 (1 - e^(-t/tau))", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns9', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS9a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS9a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The temperature of a bath is measured with a sensor-and-well system that behaves as a first-order system with time constant 30 s. The bath temperature is suddenly raised by 10 degC.

b) Find the indicated rise after 45 s. (2 marks)', 'b) At t = 45 s, e^(-1.5) = 0.2231, so y = 10 x (1 - 0.2231) = 7.77 degC.', null, '[{"point": "y(45) = 10 (1 - e^(-1.5)) = 7.77 degC", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns9', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS9b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS9b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS9b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS9b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The temperature of a bath is measured with a sensor-and-well system that behaves as a first-order system with time constant 30 s. The bath temperature is suddenly raised by 10 degC.

c) After what time does it reach 98 % of the final value? (1 mark)', 'c) The response reaches 98 % in about four time constants: 4 x 30 = 120 s (1 - e^-4 = 0.982).', null, '[{"point": "98 % at about 4 tau = 120 s", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns9', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS9c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS9c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The temperature of a bath is measured with a sensor-and-well system that behaves as a first-order system with time constant 30 s. The bath temperature is suddenly raised by 10 degC.

d) Name one way to reduce the lag. (1 mark)', 'd) The lag is reduced with a thin-walled, small thermowell or bare sensor, good thermal contact (filling with oil or paste) and good flow or stirring around the sensor.', null, '[{"point": "Use a smaller/ thinner well, better thermal contact, bare sensor, stirring", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns9', 4, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS9d', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS9d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A second-order control system has natural frequency 10 rad/s and damping ratio 0.4.

a) Find the percentage maximum overshoot of its step response. (2 marks)', 'a) Overshoot = exp(-pi zeta/sqrt(1 - zeta^2)) x 100 = exp(-pi x 0.4/0.9165) x 100 = exp(-1.371) x 100 = 25.4 %.', null, '[{"point": "Mp = exp(-pi zeta/sqrt(1 - zeta^2)) x 100 = 25.4 %", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns10', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS10a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS10a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS10a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS10a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A second-order control system has natural frequency 10 rad/s and damping ratio 0.4.

b) Find the peak time. (1.5 marks)', 'b) The damped frequency is 10 x 0.9165 = 9.165 rad/s, so peak time = pi/9.165 = 0.343 s.', null, '[{"point": "tp = pi/(omega_n sqrt(1 - zeta^2)) = 0.343 s", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns10', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS10b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS10b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS10b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A second-order control system has natural frequency 10 rad/s and damping ratio 0.4.

c) Find the 2 % settling time (4/(zeta x omega_n)). (1.5 marks)', 'c) Settling time (2 % band) = 4/(zeta omega_n) = 4/(0.4 x 10) = 1.0 s.', null, '[{"point": "ts = 4/(0.4 x 10) = 1.0 s", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns10', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS10c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS10c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS10c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The characteristic equation of a closed-loop system is s^3 + 5s^2 + 8s + K = 0.

a) Form the Routh array. (2 marks)', 'a) The Routh array is: s^3 row: 1, 8; s^2 row: 5, K; s^1 row: (5 x 8 - 1 x K)/5 = (40 - K)/5, 0; s^0 row: K.', null, '[{"point": "Rows: s^3: 1, 8; s^2: 5, K; s^1: (40 - K)/5, 0; s^0: K", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns11', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS11a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS11a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS11a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS11a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The characteristic equation of a closed-loop system is s^3 + 5s^2 + 8s + K = 0.

b) Find the range of K for stability. (2 marks)', 'b) For stability all the entries in the first column must be positive: K > 0 and (40 - K)/5 > 0, so 0 < K < 40. At K = 40 the s^1 row becomes zero and the system oscillates at constant amplitude (marginal stability).', null, '[{"point": "All first-column entries positive: K > 0 and (40 - K)/5 > 0, so 0 < K < 40", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns11', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS11b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS11b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS11b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS11b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The characteristic equation of a closed-loop system is s^3 + 5s^2 + 8s + K = 0.

c) What does a row of zeros in the Routh array signify? (1 mark)', 'c) A complete row of zeros indicates roots that are symmetrically placed about the origin, such as a pair on the imaginary axis; the auxiliary equation formed from the row above gives these roots.', null, '[{"point": "A row of zeros means roots symmetric about the origin (e.g. a pair on the imaginary axis), found via the auxiliary equation", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns11', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS11c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS11c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'PLC programming.

a) Describe the scan cycle of a PLC. (2 marks)', 'a) A PLC repeats a cycle: it reads the states of all inputs into an input image table; it executes the user program rung by rung from first to last, using that image; it writes the results to the output image table and updates the physical outputs; and it does housekeeping such as communication and diagnostics. The time for the whole cycle is the scan time, usually a few milliseconds.', null, '[{"point": "Read inputs, execute program from the first rung to the last, update outputs, housekeeping/ communications; repeated continuously (scan time in ms)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns12', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS12a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS12a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS12a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS12a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'PLC programming.

b) Describe, with the contacts and coils used, a ladder logic circuit for starting and stopping a motor with a start push-button, a stop push-button and an overload contact, with seal-in. (3 marks)', 'b) One rung: a normally-open start contact (I:Start) in parallel with a normally-open contact of the motor output (the seal-in or holding contact), followed in series by a normally-closed stop contact (I:Stop) and a normally-closed overload contact (I:OL), and then the output coil (Q:Motor). Pressing start energises the coil; the seal-in contact then keeps it on after the button is released. Pressing stop or an overload trip opens the circuit and drops the motor out.', null, '[{"point": "Normally-open start in parallel with the motor contactor''s own auxiliary contact (seal-in), in series with normally-closed stop and normally-closed overload, driving the motor coil", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns12', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS12b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS12b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS12b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS12b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Industrial communication.

a) Name two features of the HART protocol. (1.5 marks)', 'a) HART places a digital signal (frequency-shift keying) on top of the 4-20 mA loop current without disturbing the analogue signal, so a smart device can be configured and give diagnostics and extra variables while the loop continues to work.', null, '[{"point": "Digital signal superimposed on 4-20 mA (FSK), two-way communication with smart devices, device configuration/ diagnostics, no effect on analogue signal (any two)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns13', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS13a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS13a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS13a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Industrial communication.

b) Differentiate Modbus RTU (serial) from Modbus TCP. (1.5 marks)', 'b) Modbus RTU runs on a serial line such as RS-485 with a master polling slaves in a compact binary frame with a CRC; Modbus TCP carries the same type of messages inside TCP/IP over Ethernet, so it is faster, allows several clients and is connected through normal network equipment.', null, '[{"point": "RTU: serial line (RS-485), master-slave, binary; TCP: carried in Ethernet/ TCP-IP, many masters, faster, longer reach", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns13', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS13b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS13b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS13b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Industrial communication.

c) State two advantages of a fieldbus (such as Profibus or Foundation Fieldbus) over conventional 4-20 mA wiring. (2 marks)', 'c) A fieldbus connects many instruments on one cable, which saves wiring, installation and cost; it carries several process variables plus diagnostics from each device, allows configuration from the control room and avoids repeated analogue/digital conversion, so accuracy is better.', null, '[{"point": "Any two: less cabling, multiple variables and diagnostics per device, remote configuration, higher accuracy (no D/A-A/D), easier expansion (1 mark each)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns13', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS13c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS13c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS13c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS13c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Control valve sizing and characteristics.

a) Differentiate linear and equal-percentage inherent characteristics, and state where each is preferred. (2.5 marks)', 'a) In a linear valve the flow changes by equal amounts for equal steps of stem travel (flow proportional to opening); it is preferred where the pressure drop across the valve stays roughly constant and the process gain is steady. In an equal-percentage valve each step of travel changes the flow by the same percentage of the flow at that point, so the gain is small at low opening and large at high opening; installed in a system where most of the drop is in the piping at high flow, it gives a nearly linear installed response, so it is common in temperature and pressure loops and where the pressure drop falls as flow rises.', null, '[{"point": "Linear: flow change proportional to travel change; used where pressure drop across the valve is nearly constant (e.g. level, flow loops with big dP variations little)", "marks": 1.25}, {"point": "Equal-percentage: equal increments of travel give equal percentage changes in flow; used where pressure drop varies/ the process gain falls with load (temperature, pressure loops)", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns14', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS14a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS14a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS14a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS14a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Control valve sizing and characteristics.

b) A control valve passes water (relative density 1.0) at 20 m3/h with a pressure drop of 1.5 bar. Find the flow coefficient Kv = Q/sqrt(dP/SG) and the Cv (Cv = 1.156 Kv). (2.5 marks)', 'b) Kv = Q/sqrt(dP/SG) = 20/sqrt(1.5) = 16.3 m3/h; Cv = 1.156 x 16.3 = 18.9.', null, '[{"point": "Kv = 20/sqrt(1.5) = 16.3", "marks": 1.5}, {"point": "Cv = 1.156 x 16.3 = 18.9", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns14', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS14b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS14b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS14b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS14b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Cascade control.

a) Describe a cascade control scheme using a block-diagram description (primary and secondary loops). (2 marks)', 'a) Two controllers are nested: the primary (master) controller measures the main process variable and compares it with the set point; its output is not sent to the valve but is the set point of the secondary (slave) controller, which measures a related variable that responds quickly and whose output moves the valve.', null, '[{"point": "The primary (master) controller output is the set point of the secondary (slave) controller, whose output drives the valve; secondary measures an intermediate variable that responds fast", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns15', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS15a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS15a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS15a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS15a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Cascade control.

b) Give an example of its use in a jacketed reactor. (1.5 marks)', 'b) In a jacketed reactor the master controller holds the reactor temperature and gives a set point to a slave controller on the jacket temperature, which operates the coolant valve. A change in the coolant supply pressure or temperature is seen first by the jacket-temperature loop and is corrected quickly before it can disturb the reactor temperature.', null, '[{"point": "Reactor temperature (master) sets jacket temperature (slave) which manipulates coolant valve; jacket disturbances (coolant pressure/ temperature) are corrected before they reach the reactor", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns15', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS15b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS15b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS15b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Cascade control.

c) State two conditions that must be met for cascade control to work well. (1.5 marks)', 'c) The secondary loop must be much faster than the primary loop, the main disturbances must act within the secondary loop, and the secondary loop is tuned first (in manual for the primary) and then the primary.', null, '[{"point": "Any two: secondary loop much faster than primary, disturbance enters the secondary loop, secondary variable measurable, tuned inner loop first (0.75 mark each)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns15', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS15c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS15c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS15c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In a blending process, stream A (main) is measured and stream B is added in a fixed ratio of A:B = 3:1 by ratio control.

a) Explain how ratio control is implemented. (2 marks)', 'a) The flow of the uncontrolled (''wild'') stream A is measured, multiplied by a ratio (here 1/3) in a ratio station or multiplier, and the result is used as the set point of the flow controller on stream B, so B follows every change of A in the correct proportion.', null, '[{"point": "The measured flow of the wild stream A is multiplied by the ratio (1/3) to give the set point of the flow controller of stream B (ratio station/ multiplier)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns16', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS16a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS16a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS16a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS16a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In a blending process, stream A (main) is measured and stream B is added in a fixed ratio of A:B = 3:1 by ratio control.

b) If A flows at 120 L/min, what is the set point for B? (1 mark)', 'b) Set point of B = 120 x (1/3) = 40 L/min.', null, '[{"point": "B = 120/3 = 40 L/min", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns16', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS16b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS16b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In a blending process, stream A (main) is measured and stream B is added in a fixed ratio of A:B = 3:1 by ratio control.

c) Name two other applications of ratio control. (2 marks)', 'c) Air-to-fuel ratio control in boilers and furnaces, and dosing of chlorine or coagulant in proportion to the water flow; also reactant feed ratios in chemical reactors.', null, '[{"point": "Any two: air-fuel ratio in burners, chemical dosing (chlorine to water flow), reactant feed ratio, paint mixing (1 mark each)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns16', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS16c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS16c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS16c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS16c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Hazardous areas.

a) What is meant by an intrinsically safe circuit? (2 marks)', 'a) An intrinsically safe circuit has so little energy, because the voltage, current and the energy stored in inductance and capacitance are limited, that any spark or hot surface (even with up to two faults) cannot ignite the explosive atmosphere.', null, '[{"point": "Circuit whose energy (voltage, current, stored energy in L and C) is limited so that a spark or hot surface cannot ignite the atmosphere, even under fault", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns17', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS17a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS17a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS17a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS17a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Hazardous areas.

b) Define Zone 0, Zone 1 and Zone 2 for gas atmospheres. (2 marks)', 'b) Zone 0: an explosive gas atmosphere is present continuously or for long periods; Zone 1: it is likely to occur in normal operation; Zone 2: it is not likely in normal operation and, if it occurs, lasts only a short time.', null, '[{"point": "Zone 0: explosive gas present continuously or for long periods; Zone 1: likely in normal operation; Zone 2: not likely, only briefly", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns17', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS17b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS17b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS17b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS17b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Hazardous areas.

c) What is the function of a Zener barrier? (1 mark)', 'c) A Zener barrier between the safe and hazardous areas diverts excess voltage to earth through Zener diodes and limits the current with a resistor, so that only a safe amount of energy reaches the field device.', null, '[{"point": "Limits the voltage and current that can reach the hazardous area (safety barrier between safe and hazardous areas)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns17', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS17c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS17c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Safety instrumented systems.

a) What is a safety integrity level (SIL)? (1.5 marks)', 'a) The SIL (levels 1 to 4 in IEC 61508) is a measure of the reliability needed from a safety function; the higher the level, the lower the permitted chance that it fails when it is needed.', null, '[{"point": "A discrete level (1-4) of the reliability required of a safety function; a higher SIL gives a lower probability of failure on demand", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: IEC 61508-1 Tables 2 and 3 (SIL bands, low-demand PFDavg), confirmed from secondary summaries: Intertek, ''IEC 61508 demand modes'' https://www.intertek.com/blog/2026/04-01-iec-61508-understanding-demand-modes/ ; PR electronics SIL poster https://www.prelectronics.com/media/vzfoubbd/sil-poster-a1-2307.pdf (search summaries only, pages not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns18', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS18a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS18a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS18a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Safety instrumented systems.

b) State the PFDavg range for SIL 2 and SIL 3 in the low-demand mode. (1.5 marks)', 'b) For low-demand operation, SIL 2 corresponds to an average probability of failure on demand of at least 10^-3 and less than 10^-2; SIL 3 to at least 10^-4 and less than 10^-3.', null, '[{"point": "SIL 2: 10^-3 to below 10^-2; SIL 3: 10^-4 to below 10^-3", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: IEC 61508-1 Tables 2 and 3 (SIL bands, low-demand PFDavg), confirmed from secondary summaries: Intertek, ''IEC 61508 demand modes'' https://www.intertek.com/blog/2026/04-01-iec-61508-understanding-demand-modes/ ; PR electronics SIL poster https://www.prelectronics.com/media/vzfoubbd/sil-poster-a1-2307.pdf (search summaries only, pages not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns18', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS18b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS18b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS18b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Safety instrumented systems.

c) A safety function has PFDavg = 0.005. Find its risk reduction factor and its SIL. (2 marks)', 'c) The risk reduction factor is 1/PFDavg = 1/0.005 = 200. Since 0.005 lies between 10^-3 and 10^-2, the function achieves SIL 2.', null, '[{"point": "RRF = 1/0.005 = 200; PFDavg between 10^-3 and 10^-2, so SIL 2", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: IEC 61508-1 Tables 2 and 3 (SIL bands, low-demand PFDavg), confirmed from secondary summaries: Intertek, ''IEC 61508 demand modes'' https://www.intertek.com/blog/2026/04-01-iec-61508-understanding-demand-modes/ ; PR electronics SIL poster https://www.prelectronics.com/media/vzfoubbd/sil-poster-a1-2307.pdf (search summaries only, pages not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns18', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS18c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS18c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS18c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS18c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Pressure measurement.

a) Describe the working of a Bourdon tube pressure gauge. (2 marks)', 'a) A Bourdon gauge has a curved, flattened (oval) metal tube closed at one end. When pressure is applied inside, the cross-section tends to become round and the tube tries to straighten; the movement of the closed tip is transmitted by a link and a toothed sector and pinion to a pointer moving over a scale.', null, '[{"point": "Flattened curved tube closed at one end; internal pressure tends to straighten it; tip movement is magnified through linkage and sector to a pointer", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns19', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS19a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS19a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS19a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS19a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Pressure measurement.

b) A U-tube manometer filled with mercury (density 13,600 kg/m3) reads a gauge pressure of 25 kPa. Find the height difference. (1.5 marks)', 'b) h = P/(rho g) = 25,000/(13,600 x 9.81) = 0.187 m, about 187 mm of mercury.', null, '[{"point": "h = P/(rho g) = 25,000/(13,600 x 9.81) = 0.187 m = 187 mm", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns19', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS19b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS19b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS19b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Pressure measurement.

c) What height would the same pressure show if water were used? (1.5 marks)', 'c) With water: h = 25,000/(1,000 x 9.81) = 2.55 m, which is why mercury is used for large pressures.', null, '[{"point": "h = 25,000/(1,000 x 9.81) = 2.55 m", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns19', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS19c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS19c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS19c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Electromagnetic flowmeters.

a) State the principle on which the electromagnetic flowmeter works. (1.5 marks)', 'a) By Faraday''s law, a conducting liquid flowing through a magnetic field produces an emf, at right angles to both, proportional to the average velocity; electrodes in the pipe wall pick up this voltage.', null, '[{"point": "Faraday''s law: a conductor (the liquid) moving through a magnetic field induces an emf proportional to the velocity, picked up by two electrodes", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns20', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS20a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS20a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS20a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Electromagnetic flowmeters.

b) For a magnetic flux density of 0.02 T, a pipe diameter of 0.1 m and an average velocity of 2 m/s, find the induced emf (e = B D v). (1.5 marks)', 'b) e = B D v = 0.02 x 0.1 x 2 = 0.004 V = 4 mV.', null, '[{"point": "e = 0.02 x 0.1 x 2 = 4 mV", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns20', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS20b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS20b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS20b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Electromagnetic flowmeters.

c) Give two limitations of the meter. (2 marks)', 'c) The liquid must be electrically conductive, so it does not work on gases or pure hydrocarbons; the pipe must run full, and the meter is costly and may be affected by fouling of the electrodes or a damaged lining.', null, '[{"point": "Any two: liquid must be conductive, does not measure gases/ non-conductive oils, cost, needs full pipe, lining and electrode fouling (1 mark each)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns20', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS20c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS20c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS20c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS20c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'pH measurement.

a) State the Nernst relation for a pH electrode and its slope at 25 degC. (1.5 marks)', 'a) The electrode voltage is E = E0 - (2.303 R T/F) x pH; at 25 degC the slope is 59.16 mV per pH unit (the voltage rises as the pH falls).', null, '[{"point": "E changes by about 59.16 mV per pH unit at 25 degC (E = E0 - 2.303 RT/F x pH)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns21', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS21a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS21a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS21a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'pH measurement.

b) Find the electrode voltage change between pH 7 and pH 4 at 25 degC (slope 59.16 mV/pH). (1.5 marks)', 'b) Between pH 7 and pH 4: 3 x 59.16 = 177.5 mV.', null, '[{"point": "3 x 59.16 = 177.5 mV (positive towards acidic side)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns21', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS21b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS21b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS21b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'pH measurement.

c) Why is temperature compensation needed and why is a two-point calibration done? (2 marks)', 'c) The slope is proportional to the absolute temperature (about 64 mV/pH at 50 degC), so the temperature is measured and the transmitter corrects it. Two-point calibration with two buffer solutions (for example pH 7 and pH 4 or 10) corrects both the offset (zero) and the slope of the electrode, which changes as the glass ages.', null, '[{"point": "Slope depends on temperature (about 64 mV/pH at 50 degC); two buffers (e.g. 7 and 4 or 10) fix offset and slope", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns21', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS21c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS21c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS21c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS21c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A pressure transmitter of range 0-10 bar (4-20 mA output) was checked at five points on increasing pressure. Input (bar): 0, 2.5, 5, 7.5, 10. Output (mA): 4.02, 8.05, 12.06, 16.04, 20.03.

a) Write the expected output at each point. (1 mark)', 'a) The expected output is 4 + 16 x (input/10): 4, 8, 12, 16 and 20 mA.', null, '[{"point": "Expected 4, 8, 12, 16, 20 mA", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns22', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS22a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS22a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A pressure transmitter of range 0-10 bar (4-20 mA output) was checked at five points on increasing pressure. Input (bar): 0, 2.5, 5, 7.5, 10. Output (mA): 4.02, 8.05, 12.06, 16.04, 20.03.

b) Calculate the error at each point in mA and as a percentage of span. (2.5 marks)', 'b) Errors (actual - expected): +0.02, +0.05, +0.06, +0.04 and +0.03 mA. The span is 16 mA, so the percentage errors are 0.125 %, 0.31 %, 0.375 %, 0.25 % and 0.19 % of span.', null, '[{"point": "Errors +0.02, +0.05, +0.06, +0.04, +0.03 mA; as % of 16 mA span: 0.125, 0.31, 0.375, 0.25, 0.19 %", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns22', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS22b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS22b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS22b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS22b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A pressure transmitter of range 0-10 bar (4-20 mA output) was checked at five points on increasing pressure. Input (bar): 0, 2.5, 5, 7.5, 10. Output (mA): 4.02, 8.05, 12.06, 16.04, 20.03.

c) If the stated accuracy is +/-0.25 % of span, does the transmitter pass? What action would you take? (1.5 marks)', 'c) The largest error is 0.375 % of span, which is greater than the permitted 0.25 %, so the transmitter fails. The zero and span should be trimmed (adjusted) against the reference standard and the five-point test repeated up and down; if it cannot be brought within 0.25 %, or shows poor repeatability, the transmitter is repaired or replaced.', null, '[{"point": "Largest error 0.375 % of span exceeds 0.25 %, so it fails; trim zero and span (adjust) and recheck, replace if it cannot be brought within limits", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns22', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS22c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS22c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS22c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Eight repeated readings of a pressure (kPa) were 10.1, 10.3, 9.9, 10.2, 10.0, 10.1, 10.2 and 10.4.

a) Find the mean and the sample standard deviation. (2.5 marks)', 'a) Sum = 81.2, mean = 81.2/8 = 10.15 kPa. The sample standard deviation s = sqrt(sum of squared deviations/(n - 1)) = 0.160 kPa.', null, '[{"point": "Mean = 10.15 kPa; standard deviation = 0.160 kPa", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns23', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS23a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS23a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS23a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS23a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Eight repeated readings of a pressure (kPa) were 10.1, 10.3, 9.9, 10.2, 10.0, 10.1, 10.2 and 10.4.

b) Find the standard error (uncertainty) of the mean. (1 mark)', 'b) Standard error of the mean = s/sqrt(n) = 0.160/2.83 = 0.057 kPa.', null, '[{"point": "0.160/sqrt(8) = 0.057 kPa", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns23', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS23b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS23b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Eight repeated readings of a pressure (kPa) were 10.1, 10.3, 9.9, 10.2, 10.0, 10.1, 10.2 and 10.4.

c) The power P = V^2/R is computed from V (+/-1 %) and R (+/-2 %). Find the limiting percentage error in P. (1.5 marks)', 'c) For P = V^2/R, the limiting (worst-case) relative error is 2 x (error in V) + (error in R) = 2 x 1 % + 2 % = 4 %.', null, '[{"point": "Limiting error = 2 x 1 + 2 = 4 %", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns23', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS23c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS23c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS23c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A first-order RC low-pass filter with R = 1.59 kohm and C = 1 microfarad is used to filter noise from a sensor signal.

a) Find the cut-off frequency. (1.5 marks)', 'a) fc = 1/(2 pi R C) = 1/(2 x 3.1416 x 1590 x 10^-6) = 100 Hz.', null, '[{"point": "fc = 1/(2 pi R C) = 100 Hz", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns24', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS24a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS24a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS24a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A first-order RC low-pass filter with R = 1.59 kohm and C = 1 microfarad is used to filter noise from a sensor signal.

b) Find the magnitude ratio and the attenuation in dB at 1 kHz. (2.5 marks)', 'b) At 1 kHz, f/fc = 10, so |H| = 1/sqrt(1 + 100) = 0.0995, i.e. about -20 dB (the output is ten times smaller).', null, '[{"point": "|H| = 1/sqrt(1 + (1000/100)^2) = 0.0995", "marks": 1.25}, {"point": "Attenuation = 20 log(0.0995) = -20 dB", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns24', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS24b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS24b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS24b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS24b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A first-order RC low-pass filter with R = 1.59 kohm and C = 1 microfarad is used to filter noise from a sensor signal.

c) Why must the filter cut-off be above the signal bandwidth? (1 mark)', 'c) The signal itself must lie within the pass band; if the cut-off is below the signal''s highest frequency, the filter will reduce and delay the wanted signal as well as the noise.', null, '[{"point": "Otherwise the wanted signal is also attenuated and delayed", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns24', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS24c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS24c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Noise and wiring in instrumentation.

a) State three precautions for wiring low-level analogue signals near power cables. (3 marks)', 'a) Use twisted-pair cable with a shield for each signal, and a differential input at the receiver; keep signal cables well away from power and motor cables (separate trays, or crossing at right angles if they must meet); keep runs short and use current (4-20 mA) signals for long distances; fit filters where needed.', null, '[{"point": "Any three: twisted-pair, shielded cable; separate signal and power trays/ keep distance and cross at right angles; use differential inputs; short runs; filters; use current signals (1 mark each)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns25', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS25a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS25a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS25a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS25a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Noise and wiring in instrumentation.

b) Why should a cable shield normally be grounded at one end only? (2 marks)', 'b) Earth points at two ends of a cable are seldom at the same voltage, so a current (ground loop) flows through the shield and couples noise into the signal. Earthing the shield at one end, normally at the control-room, still screens electric fields but cannot carry a loop current.', null, '[{"point": "Grounding at both ends allows ground-loop current from differences in earth potential, which injects noise; one end (usually the control-room end) avoids the loop while still shielding", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns25', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS25b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS25b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS25b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS25b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'An ultrasonic level sensor is mounted at the top of a tank 5 m above the bottom. It sends a pulse and receives the echo from the liquid surface after 11.66 ms. Take the speed of sound in air as 343 m/s.

a) Find the distance from the sensor to the liquid surface. (1.5 marks)', 'a) The pulse travels to the surface and back, so d = c t/2 = 343 x 0.01166/2 = 2.0 m.', null, '[{"point": "d = c t/2 = 343 x 0.01166/2 = 2.0 m", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns26', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS26a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS26a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS26a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'An ultrasonic level sensor is mounted at the top of a tank 5 m above the bottom. It sends a pulse and receives the echo from the liquid surface after 11.66 ms. Take the speed of sound in air as 343 m/s.

b) Find the liquid level. (1 mark)', 'b) The level = tank height - distance = 5.0 - 2.0 = 3.0 m.', null, '[{"point": "Level = 5 - 2.0 = 3.0 m", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns26', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS26b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS26b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'An ultrasonic level sensor is mounted at the top of a tank 5 m above the bottom. It sends a pulse and receives the echo from the liquid surface after 11.66 ms. Take the speed of sound in air as 343 m/s.

c) Why is temperature compensation needed, and what other conditions affect this type of measurement? (2.5 marks)', 'c) The speed of sound rises with temperature (roughly 0.17 % per degC), so a temperature sensor in the transducer corrects the calculation; otherwise a warm tank would read the wrong level. The measurement is also affected by foam, heavy vapour or dust, strong turbulence, obstructions such as ladders in the beam, and the blind zone just below the transducer where echoes cannot be read.', null, '[{"point": "Speed of sound increases with air temperature, so the distance would be wrong (about 0.17 % per degC); a temperature sensor corrects it", "marks": 1}, {"point": "Foam, vapour, dust, turbulence, obstructions, blind (dead) zone near the sensor", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns26', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS26c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS26c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS26c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS26c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In a balanced three-phase load the power is measured by the two-wattmeter method. The readings are W1 = 1.2 kW and W2 = 0.4 kW.

a) Find the total power. (1 mark)', 'a) Total power = W1 + W2 = 1.2 + 0.4 = 1.6 kW.', null, '[{"point": "P = W1 + W2 = 1.6 kW", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns27', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS27a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS27a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In a balanced three-phase load the power is measured by the two-wattmeter method. The readings are W1 = 1.2 kW and W2 = 0.4 kW.

b) Find the power factor of the load, using tan(phi) = sqrt(3)(W1 - W2)/(W1 + W2). (3 marks)', 'b) tan(phi) = sqrt(3) x (1.2 - 0.4)/(1.2 + 0.4) = 1.732 x 0.5 = 0.866, so phi = 40.9 degrees and the power factor = cos(40.9) = 0.756 (lagging for an inductive load).', null, '[{"point": "tan(phi) = 1.732 x 0.8/1.6 = 0.866, phi = 40.9 degrees", "marks": 1.5}, {"point": "Power factor = cos(40.9) = 0.756 lagging", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns27', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS27b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS27b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS27b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS27b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In a balanced three-phase load the power is measured by the two-wattmeter method. The readings are W1 = 1.2 kW and W2 = 0.4 kW.

c) Under what condition would one wattmeter read zero? (1 mark)', 'c) One wattmeter reads zero when the power factor is 0.5 (phi = 60 degrees); below 0.5 it reads negative.', null, '[{"point": "At power factor 0.5 (phi = 60 degrees)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns27', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS27c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS27c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A four-pole, 50 Hz, 400 V induction motor drives a pump through a variable-frequency drive (VFD).

a) Find the synchronous speed and the speed at 4 % slip. (1.5 marks)', 'a) Ns = 120 f/P = 120 x 50/4 = 1500 rpm. With 4 % slip the rotor speed = 1500 x (1 - 0.04) = 1440 rpm.', null, '[{"point": "Ns = 120 f/p = 120 x 50/4 = 1500 rpm; actual = 1500 x 0.96 = 1440 rpm", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns28', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS28a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS28a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS28a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A four-pole, 50 Hz, 400 V induction motor drives a pump through a variable-frequency drive (VFD).

b) What is the synchronous speed at 30 Hz and the voltage the VFD should give if the V/f ratio is kept constant? (2 marks)', 'b) At 30 Hz: Ns = 120 x 30/4 = 900 rpm. Keeping V/f constant (400/50 = 8 V/Hz) the voltage is 8 x 30 = 240 V, which keeps the flux and torque capacity constant.', null, '[{"point": "Ns = 120 x 30/4 = 900 rpm; V = 400 x 30/50 = 240 V", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns28', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS28b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS28b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS28b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS28b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A four-pole, 50 Hz, 400 V induction motor drives a pump through a variable-frequency drive (VFD).

c) State two advantages of using a VFD instead of throttling the pump discharge. (1.5 marks)', 'c) Reducing the speed with a VFD lowers the pump power roughly as the cube of the speed, so it saves much more energy than closing a throttling valve; it also gives a soft start, precise speed control and less mechanical stress and surge.', null, '[{"point": "Any two: saves energy, soft start, precise speed control, less wear/ water hammer (0.75 mark each)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns28', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS28c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS28c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS28c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Logic and voting.

a) Write the truth table of a function F(A, B, C) that is 1 when at least two of the three inputs are 1. (2 marks)', 'a) F = 1 for the input combinations (A, B, C) = 011, 101, 110 and 111, and F = 0 for 000, 001, 010 and 100.', null, '[{"point": "F = 1 for ABC = 011, 101, 110, 111 and 0 for 000, 001, 010, 100", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns29', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS29a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS29a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS29a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS29a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Logic and voting.

b) Write the simplified Boolean expression. (1.5 marks)', 'b) From the minterms 3, 5, 6 and 7 the simplified expression is F = AB + BC + AC (the majority function).', null, '[{"point": "F = AB + BC + AC", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns29', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS29b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS29b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS29b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Logic and voting.

c) Where is such a 2-out-of-3 (2oo3) voting logic used in instrumentation? (1.5 marks)', 'c) 2oo3 voting is used in safety instrumented systems, where three transmitters measure the same variable and a trip happens only if two of them agree; a single failed sensor then neither causes a false trip nor prevents a real one, giving both safety and availability.', null, '[{"point": "Safety systems: three redundant sensors/ transmitters vote; trip if two agree, so one failed sensor neither causes a spurious trip nor blocks a real trip", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-ns29', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NS29c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS29c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS29c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 1: Boiler drum level control
A small steam boiler has a drum whose level is kept by a feedwater valve. Operators report that when steam demand rises suddenly the drum level first rises and then falls so far that the low-level alarm trips. The drum level transmitter is a differential-pressure (DP) transmitter with a constant-height reference leg (height 0.8 m, filled with water at room temperature, density 997 kg/m3). In the drum, the water density is 800 kg/m3 and the steam density is 20 kg/m3. The level range to be measured is from 0.2 m to 0.7 m measured from the lower tapping. The DP is given by DP = g [0.8 x 997 - h x 800 - (0.8 - h) x 20] with h the level in metres and g = 9.81 m/s2.

Explain the cause of the initial rise and the later fall of level (shrink and swell), and why simple single-element control is unsuitable. (15 marks)', 'When steam demand rises suddenly, the drum pressure falls. Some of the water flashes into steam and bubbles form below the surface, so the mixture swells and the level indicator shows a rise, although the actual mass of water in the drum is falling because steam is leaving faster than feedwater is entering. Once the bubbles settle, the level falls rapidly (in the opposite case, a fall in demand makes the level shrink first). A single-element controller sees only the level, so on the swell it thinks the level is too high and closes the feedwater valve just when more water is needed; the real shortage then pulls the level down below the low alarm. A three-element controller, using steam flow and feedwater flow as well as level, anticipates this.', null, '[{"point": "Swell: sudden steam demand reduces drum pressure; water boils more, bubbles form, apparent level rises although water mass falls", "marks": 5}, {"point": "Shrink: opposite when demand falls or cold feedwater collapses bubbles; later, real mass loss lowers level", "marks": 4}, {"point": "Single-element controller reacts to the swell by closing the feedwater valve (wrong direction), leading to low-level trip", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case1', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC1Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 1: Boiler drum level control
A small steam boiler has a drum whose level is kept by a feedwater valve. Operators report that when steam demand rises suddenly the drum level first rises and then falls so far that the low-level alarm trips. The drum level transmitter is a differential-pressure (DP) transmitter with a constant-height reference leg (height 0.8 m, filled with water at room temperature, density 997 kg/m3). In the drum, the water density is 800 kg/m3 and the steam density is 20 kg/m3. The level range to be measured is from 0.2 m to 0.7 m measured from the lower tapping. The DP is given by DP = g [0.8 x 997 - h x 800 - (0.8 - h) x 20] with h the level in metres and g = 9.81 m/s2.

Calculate the DP at the level of 0.2 m, 0.45 m and 0.7 m, and state the calibrated range and the output of the transmitter in mA at these three levels (the transmitter is set reverse acting). (20 marks)', 'DP = g [0.8 x 997 - h x 800 - (0.8 - h) x 20] = 9.81 x [797.6 - 16 - 780 h] = 9.81 x (781.6 - 780 h). At h = 0.2 m: 9.81 x (781.6 - 156) = 9.81 x 625.6 = 6,137 Pa. At h = 0.45 m: 9.81 x (781.6 - 351) = 4,224 Pa. At h = 0.7 m: 9.81 x (781.6 - 546) = 2,311 Pa. The DP falls as the level rises (the reference leg gives the higher pressure), so the transmitter is reverse acting: 4 mA at 6.137 kPa (0.2 m, 0 %), 12 mA at 4.224 kPa (0.45 m, 50 %) and 20 mA at 2.311 kPa (0.7 m, 100 %). The span is 3.826 kPa.', null, '[{"point": "DP(0.2 m) = 9.81 x (797.6 - 160 - 12) = 6,137 Pa", "marks": 6}, {"point": "DP(0.45 m) = 4,224 Pa", "marks": 4}, {"point": "DP(0.7 m) = 2,311 Pa", "marks": 4}, {"point": "Range 6.137 kPa (4 mA at 0.2 m) to 2.311 kPa (20 mA at 0.7 m); outputs 4, 12, 20 mA; reverse acting because DP falls as level rises", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case1', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC1Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 1: Boiler drum level control
A small steam boiler has a drum whose level is kept by a feedwater valve. Operators report that when steam demand rises suddenly the drum level first rises and then falls so far that the low-level alarm trips. The drum level transmitter is a differential-pressure (DP) transmitter with a constant-height reference leg (height 0.8 m, filled with water at room temperature, density 997 kg/m3). In the drum, the water density is 800 kg/m3 and the steam density is 20 kg/m3. The level range to be measured is from 0.2 m to 0.7 m measured from the lower tapping. The DP is given by DP = g [0.8 x 997 - h x 800 - (0.8 - h) x 20] with h the level in metres and g = 9.81 m/s2.

Describe the three-element control scheme (drum level, steam flow, feedwater flow), its block diagram, and the alarms and trips that protect the boiler. (15 marks)', 'In three-element control, the steam flow signal (the load) is used as a feedforward: it is added to the output of the level controller and the sum becomes the set point of the feedwater-flow controller, which operates the feedwater valve. In this way the feedwater flow follows the steam flow immediately (so the water balance is maintained during load changes, and the swell does not move the valve the wrong way), the level controller slowly trims the sum to correct any imbalance and measurement drift, and the inner feedwater flow loop quickly corrects pressure disturbances in the feed line. Protection: independent high and low level alarms, a low-low level trip that shuts down the burners and a high-high level trip to avoid carry-over of water into the steam line, an alarm for large mismatch between steam and feedwater flows, and 2-out-of-3 voting on level transmitters so one failed transmitter does not cause a false trip.', null, '[{"point": "Level controller output (slow trim) added to steam-flow feedforward, forming set point of feedwater flow controller (cascade)", "marks": 6}, {"point": "Roles: steam flow = feedforward for load; feedwater flow loop removes feedwater pressure disturbances; level = feedback trim", "marks": 4}, {"point": "Alarms/ trips: low and high level, low-low trip (fuel cut), high-high, deviation between steam and feedwater flow, transmitter validation/ voting", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case1', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC1Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 2: Two-pump level control of a storage tank
A water storage tank with a floor area of 6 m2 is to be controlled by a PLC with two identical pumps (Pump 1 and Pump 2) that empty it into a distribution line. The lead pump starts when the level reaches 2.0 m, the lag pump starts if the level reaches 2.5 m, and both stop when the level falls to 0.5 m. A high-high level at 3.0 m must raise an alarm and stop the inflow valve. The pumps alternate in the lead role each cycle, and a pump with a thermal-overload fault must be locked out. Inflow is a steady 5 m3/h and each pump delivers 15 m3/h. Level is sensed by float switches LS1 (0.5 m), LS2 (2.0 m), LS3 (2.5 m) and LS4 (3.0 m), the start/stop selector (Auto/ Off) and the pump overload contacts.

Prepare an input/ output list for the PLC with suitable addresses and signal types, and calculate the volume pumped per cycle, the time for one pump to empty it and the time to fill, and the number of cycles per day. (20 marks)', 'Inputs (discrete, 24 V DC): I0.0 LS1 low level (0.5 m); I0.1 LS2 start level (2.0 m); I0.2 LS3 lag-pump level (2.5 m); I0.3 LS4 high-high level (3.0 m); I0.4 selector in Auto; I0.5 Pump 1 overload healthy; I0.6 Pump 2 overload healthy. Outputs: Q0.0 Pump 1 contactor; Q0.1 Pump 2 contactor; Q0.2 inflow valve; Q0.3 alarm lamp/horn. Calculation: volume between 0.5 m and 2.0 m = 6 x 1.5 = 9 m3. During pump-down the net removal of one pump is 15 - 5 = 10 m3/h, so it takes 9/10 = 0.9 h = 54 min. Filling at 5 m3/h takes 9/5 = 1.8 h = 108 min. One cycle is 162 min, so there are 1,440/162 = 8.9 cycles per day; this limits the number of motor starts, which is good for the pumps.', null, '[{"point": "Inputs: LS1-LS4 (discrete), selector, two overload contacts; outputs: Pump 1/2 contactors, inflow valve, alarm horn/ lamp", "marks": 6}, {"point": "Volume = 6 x (2.0 - 0.5) = 9 m3", "marks": 3}, {"point": "Pump-down at net 15 - 5 = 10 m3/h: 0.9 h = 54 min", "marks": 4}, {"point": "Fill time = 9/5 = 1.8 h = 108 min", "marks": 3}, {"point": "Cycles/day = 1,440/(54 + 108) = about 8.9", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case2', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC2Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 2: Two-pump level control of a storage tank
A water storage tank with a floor area of 6 m2 is to be controlled by a PLC with two identical pumps (Pump 1 and Pump 2) that empty it into a distribution line. The lead pump starts when the level reaches 2.0 m, the lag pump starts if the level reaches 2.5 m, and both stop when the level falls to 0.5 m. A high-high level at 3.0 m must raise an alarm and stop the inflow valve. The pumps alternate in the lead role each cycle, and a pump with a thermal-overload fault must be locked out. Inflow is a steady 5 m3/h and each pump delivers 15 m3/h. Level is sensed by float switches LS1 (0.5 m), LS2 (2.0 m), LS3 (2.5 m) and LS4 (3.0 m), the start/stop selector (Auto/ Off) and the pump overload contacts.

Describe the control logic for lead/lag operation with alternation and fault lock-out, and sketch the main ladder rungs in words. (20 marks)', 'Rung 1 (lead start): when LS2 closes and the selector is in Auto, the pump chosen as lead is energised and sealed in by its own contact; the seal-in is broken when LS1 opens (the level has fallen to 0.5 m). Rung 2 (lag start): LS3 energises the other pump, which also stops at LS1. Rung 3 (alternation): each time the pumps stop (falling edge of LS1 or when the running pumps drop out) a toggle bit changes state; it decides whether pump 1 or pump 2 is lead in the next cycle. Rung 4 (fault lock-out): each pump rung includes its normally-closed thermal overload contact; if a pump trips, its rung opens, a latched fault bit sounds the alarm and the other pump is forced to be the lead (and the lag function is lost). Rung 5 (high-high): LS4 closes the inflow valve output and sets the alarm, which is reset by the operator. All outputs are dropped when the selector is Off.', null, '[{"point": "Lead pump start at LS2 (latched) and stop at LS1; lag pump start at LS3, stop at LS1", "marks": 6}, {"point": "Alternation using a flip-flop/ cycle counter toggled when pumps stop, swapping lead and lag", "marks": 5}, {"point": "Lock-out: overload contact opens the pump rung, other pump takes over lead; alarm", "marks": 5}, {"point": "High-high LS4 alarm, inflow valve closes, interlock; Auto/ Off selector", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case2', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC2Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 2: Two-pump level control of a storage tank
A water storage tank with a floor area of 6 m2 is to be controlled by a PLC with two identical pumps (Pump 1 and Pump 2) that empty it into a distribution line. The lead pump starts when the level reaches 2.0 m, the lag pump starts if the level reaches 2.5 m, and both stop when the level falls to 0.5 m. A high-high level at 3.0 m must raise an alarm and stop the inflow valve. The pumps alternate in the lead role each cycle, and a pump with a thermal-overload fault must be locked out. Inflow is a steady 5 m3/h and each pump delivers 15 m3/h. Level is sensed by float switches LS1 (0.5 m), LS2 (2.0 m), LS3 (2.5 m) and LS4 (3.0 m), the start/stop selector (Auto/ Off) and the pump overload contacts.

Describe the tests to be carried out when commissioning the PLC system, and the faults to look for when the pumps run too often (short cycling) or fail to start. (10 marks)', 'Commissioning: first check the wiring and the I/O points one by one by operating each float switch by hand and observing the input lamps on the PLC; test each output with the pump isolated; simulate the levels in order (LS2, LS3, LS1) and check that the lead and lag pumps start and stop as designed and the lead pump changes on the next cycle; trip an overload to verify lock-out and alarm; operate LS4 to check that the inflow valve closes and the alarm sounds; and finally run with real water and record the cycle times against the calculated values. If the pumps short-cycle, look for floats that chatter (turbulence, wrong type), a dead band between start and stop that is too small, or missing seal-in logic. If a pump does not start, check the selector position, the overload contact, the fuse, the contactor coil and the cable.', null, '[{"point": "Checks: I/O check (force inputs, see lamp), simulate levels, overload trip test, alternation, high-high test, manual operation", "marks": 5}, {"point": "Short cycling: float switch dead band too small, wrong LS height, chattering floats, no seal-in; no start: overload tripped, selector Off, contactor/ wiring, fuse", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case2', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC2Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 3: Flow measurement with an orifice plate
A water line of 100 mm inside diameter carries water (density 1,000 kg/m3) and is fitted with a concentric orifice plate of bore 50 mm (beta = 0.5), with discharge coefficient Cd = 0.61. The flow equation is Q = Cd x A0 x E x sqrt(2 dP/rho), with A0 the orifice area and E = 1/sqrt(1 - beta^4). The DP transmitter is ranged 0-40 kPa to represent 0-40 m3/h (rounded). A new operator finds that the flow reading is high at low flow and is unsure how the 4-20 mA signal relates to flow.

Calculate the flow at a differential pressure of 40 kPa, and the differential pressure and the transmitter current (4-20 mA) at a flow of 25 m3/h, with and without a square-root extractor. (20 marks)', 'Orifice area A0 = (pi/4) x 0.05^2 = 0.001963 m2; E = 1/sqrt(1 - 0.5^4) = 1/sqrt(0.9375) = 1.033. At dP = 40 kPa: Q = 0.61 x 0.001963 x 1.033 x sqrt(2 x 40,000/1,000) = 0.61 x 0.001963 x 1.033 x 8.944 = 0.01106 m3/s = 39.8 m3/h, i.e. about 40 m3/h, which agrees with the transmitter range. At 25 m3/h the DP is 40 x (25/40)^2 = 15.6 kPa. A transmitter linear in DP gives 4 + 16 x (15.6/40) = 10.25 mA, which would wrongly suggest 39 % of flow (the flow is actually 62.5 % of range). With a square-root extractor the signal is linear in flow: 4 + 16 x (25/40) = 14.0 mA.', null, '[{"point": "A0 = pi/4 x 0.05^2 = 0.001963 m2; E = 1.033", "marks": 4}, {"point": "Q at 40 kPa = 0.61 x 0.001963 x 1.033 x sqrt(80) = 0.01106 m3/s = 39.8 m3/h (about 40)", "marks": 6}, {"point": "DP at 25 m3/h = 40 x (25/40)^2 = 15.6 kPa", "marks": 4}, {"point": "Current: linear in DP = 4 + 16 x 15.6/40 = 10.25 mA; with square root extraction 4 + 16 x 25/40 = 14.0 mA", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case3', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC3Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC3Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 3: Flow measurement with an orifice plate
A water line of 100 mm inside diameter carries water (density 1,000 kg/m3) and is fitted with a concentric orifice plate of bore 50 mm (beta = 0.5), with discharge coefficient Cd = 0.61. The flow equation is Q = Cd x A0 x E x sqrt(2 dP/rho), with A0 the orifice area and E = 1/sqrt(1 - beta^4). The DP transmitter is ranged 0-40 kPa to represent 0-40 m3/h (rounded). A new operator finds that the flow reading is high at low flow and is unsure how the 4-20 mA signal relates to flow.

Explain why the reading is poor at low flow, state the turn-down limit of a square-law (orifice) flowmeter, and give two alternative flow meters with a reason for each. (15 marks)', 'At 10 % of the flow the DP is only 1 % of its maximum (the square law), so a small zero drift or noise in the transmitter becomes a large error in flow; consequently an orifice meter is accurate only over a limited range (a turn-down of about 3:1 to 4:1). Alternatives for a wider range: an electromagnetic flowmeter, which has no obstruction in the line, a linear output and a very wide range, for conductive liquids such as water; a vortex flowmeter, which has no moving parts and works on liquids, gases and steam; or an ultrasonic clamp-on meter when the pipe cannot be cut. A Coriolis meter measures mass flow directly and with high accuracy but costs more.', null, '[{"point": "DP falls with the square of flow: at 10 % flow DP is 1 % of range, so noise and zero error become large; practical turn-down about 3:1 to 4:1", "marks": 7}, {"point": "Alternatives: electromagnetic (no obstruction, wide range), vortex (steam/ liquid, no moving parts), Coriolis (mass flow), turbine/ ultrasonic (any two with reasons)", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case3', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC3Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC3Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC3Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC3Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 3: Flow measurement with an orifice plate
A water line of 100 mm inside diameter carries water (density 1,000 kg/m3) and is fitted with a concentric orifice plate of bore 50 mm (beta = 0.5), with discharge coefficient Cd = 0.61. The flow equation is Q = Cd x A0 x E x sqrt(2 dP/rho), with A0 the orifice area and E = 1/sqrt(1 - beta^4). The DP transmitter is ranged 0-40 kPa to represent 0-40 m3/h (rounded). A new operator finds that the flow reading is high at low flow and is unsure how the 4-20 mA signal relates to flow.

State the installation requirements for the orifice plate and impulse lines, and describe the daily and periodic checks for the loop. (15 marks)', 'The orifice plate must be fitted with its sharp edge facing upstream and concentric with the pipe, with enough straight pipe upstream and downstream (the length depends on the fittings, typically more than 10 pipe diameters upstream and fewer downstream) or a flow conditioner so the profile is undisturbed, and the pipe must run full. The impulse lines to the transmitter should be as short as possible, sloped so that air can rise back to the pipe (for liquids), of equal length and temperature, and fitted with vent and drain valves; a three-valve (or five-valve) manifold allows the transmitter to be zeroed and isolated without shutting down the line. Routine work: check for leaks, blow down the lines, check the zero with the manifold equalised, inspect the plate edge for wear or build-up at the shutdowns and calibrate the transmitter at fixed intervals.', null, '[{"point": "Straight pipe runs upstream/ downstream, flow conditioner, orifice correctly oriented/ concentric, pressure taps, full pipe", "marks": 6}, {"point": "Impulse lines: short, sloping, no air pockets/ vent and drain, equal liquid legs, three-valve manifold, isolating/ seal pots for dirty liquids", "marks": 5}, {"point": "Checks: zero check using manifold, leaks, plate wear/ edge sharpness, calibration", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case3', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC3Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC3Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC3Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC3Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 4: Temperature control of a shell-and-tube heater
A heat exchanger heats 2 kg/s of process water from 20 degC to 60 degC with saturated steam on the shell side (latent heat 2,100 kJ/kg, specific heat of water 4.18 kJ/kg K). The outlet temperature is controlled by a single PID loop that adjusts the steam valve. Operators find that when the inlet water flow changes by 20 % the outlet temperature deviates by several degrees before recovering, and the loop is often disturbed by changes in the steam supply pressure.

Calculate the heat duty and the steam flow required (in kg/s and kg/h). (10 marks)', 'Heat duty Q = m cp dT = 2 x 4.18 x (60 - 20) = 334.4 kW. Steam flow = Q/latent heat = 334.4/2,100 = 0.159 kg/s = 573 kg/h (ideal; real consumption is slightly higher because of losses).', null, '[{"point": "Q = 2 x 4.18 x 40 = 334.4 kW", "marks": 5}, {"point": "Steam = 334.4/2,100 = 0.159 kg/s = 573 kg/h", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case4', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC4Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC4Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC4Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC4Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 4: Temperature control of a shell-and-tube heater
A heat exchanger heats 2 kg/s of process water from 20 degC to 60 degC with saturated steam on the shell side (latent heat 2,100 kJ/kg, specific heat of water 4.18 kJ/kg K). The outlet temperature is controlled by a single PID loop that adjusts the steam valve. Operators find that when the inlet water flow changes by 20 % the outlet temperature deviates by several degrees before recovering, and the loop is often disturbed by changes in the steam supply pressure.

Explain the cause of each of the two disturbances in terms of the control loop and design a control scheme combining feedforward on water flow and cascade on steam pressure; draw (describe) the scheme. (25 marks)', 'In the existing loop the PID only acts when the outlet temperature has already moved away from the set point, and the heat exchanger has a lag and a transport delay, so a 20 % change of water flow gives a large temporary error; changes in steam supply pressure change the steam flow through the valve for the same valve position, which is also seen only after the temperature changes. Improved scheme: (1) Feedforward: a flow transmitter on the water line feeds a feedforward block that calculates the steam needed (water flow x temperature rise x cp divided by latent heat) and adds this to the output of the temperature PID, so the valve moves at the same time as the water flow changes and the PID only has to correct small errors. (2) Cascade: the temperature controller (master) outputs a steam-flow set point to a flow (or steam-pressure) controller (slave) that operates the steam valve. A fluctuation in steam supply pressure is corrected quickly within the inner loop, before it reaches the water. The scheme therefore has temperature feedback, flow feedforward and steam-flow cascade.', null, '[{"point": "Single loop reacts only after outlet temperature has changed (feedback is late) and the process has time delay/ lag", "marks": 5}, {"point": "Feedforward: measure water flow, compute steam demand (flow x delta temperature), add to PID output", "marks": 8}, {"point": "Cascade: temperature controller sets the steam-flow (or steam pressure) controller that operates the valve; supply pressure disturbances are corrected inside the fast inner loop", "marks": 8}, {"point": "Clear description/ block diagram with signals and units", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 25,
    2700, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case4', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC4Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 15.0, 1 from me_q where key = 'NC4Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 6.0, 2 from me_q where key = 'NC4Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.0, 3 from me_q where key = 'NC4Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 4: Temperature control of a shell-and-tube heater
A heat exchanger heats 2 kg/s of process water from 20 degC to 60 degC with saturated steam on the shell side (latent heat 2,100 kJ/kg, specific heat of water 4.18 kJ/kg K). The outlet temperature is controlled by a single PID loop that adjusts the steam valve. Operators find that when the inlet water flow changes by 20 % the outlet temperature deviates by several degrees before recovering, and the loop is often disturbed by changes in the steam supply pressure.

State what additional instruments are required and what protective measures are needed to avoid water hammer, overheating and condensate problems. (15 marks)', 'Additional instruments: a flow transmitter on the water line (for the feedforward), a steam flow or steam pressure transmitter (for the inner loop), an RTD for outlet temperature (existing), and a positioner on the steam valve for accurate positioning. Protection: a steam trap and a properly sloped condensate line so that condensate drains freely (condensate backing up in the shell reduces heat transfer and causes water hammer), and a vacuum breaker on the shell if the steam can condense under a vacuum; a high-temperature alarm and trip that closes the steam valve, a safety valve on the shell, and an interlock that closes the steam if the water flow is lost, so the exchanger is not overheated.', null, '[{"point": "Instruments: water flow transmitter, steam flow or pressure transmitter, outlet temperature RTD, valve positioner", "marks": 5}, {"point": "Steam trap and condensate removal, vacuum breaker, non-return/ drain to avoid waterlogging and water hammer", "marks": 5}, {"point": "High temperature alarm/ trip, safety valve, interlock to close steam if water flow is lost", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case4', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC4Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC4Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC4Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC4Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 5: Variable-speed drive for a ventilation fan
A ventilation fan in a dairy plant is driven by a 4-pole, 50 Hz induction motor of rated speed 1,440 rev/min through a damper. The plant manager proposes a variable-frequency drive (VFD) with PID control of room pressure, and an incremental encoder of 1,024 pulses per revolution on the motor shaft for speed feedback. The fan''s power varies with the cube of the speed (affinity law) and the rated input power is 7.5 kW. The fan runs 16 hours a day for 300 days a year at 80 % speed on average when controlled by a VFD (with the same airflow requirement).

Calculate (i) the encoder pulse frequency at rated speed, (ii) its angular resolution, (iii) the fan power and the percentage power saving at 80 % speed, and (iv) the yearly energy saved. (20 marks)', '(i) Rated speed = 1,440/60 = 24 rev/s, so the pulse rate = 24 x 1,024 = 24,576 pulses/s (about 24.6 kHz; 98.3 kHz if all four edges of a quadrature signal are counted). (ii) Resolution = 360/1,024 = 0.35 degrees of shaft rotation per pulse. (iii) Power at 80 % speed = 0.8^3 x 7.5 = 0.512 x 7.5 = 3.84 kW, which is a saving of 48.8 % of the rated power. (iv) The saving is 7.5 - 3.84 = 3.66 kW; energy saved per year = 3.66 x 16 x 300 = 17,568 kWh. (This assumes that the damper-controlled fan would run at the rated power, which is the conservative simple comparison.)', null, '[{"point": "(i) 1,440/60 x 1,024 = 24,576 pulses/s", "marks": 5}, {"point": "(ii) 360/1,024 = 0.35 degrees per pulse", "marks": 3}, {"point": "(iii) Power = 0.8^3 x 7.5 = 3.84 kW; saving 48.8 %", "marks": 6}, {"point": "(iv) Saving = (7.5 - 3.84) x 16 x 300 = 17,568 kWh per year", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case5', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC5Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC5Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC5Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC5Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 5: Variable-speed drive for a ventilation fan
A ventilation fan in a dairy plant is driven by a 4-pole, 50 Hz induction motor of rated speed 1,440 rev/min through a damper. The plant manager proposes a variable-frequency drive (VFD) with PID control of room pressure, and an incremental encoder of 1,024 pulses per revolution on the motor shaft for speed feedback. The fan''s power varies with the cube of the speed (affinity law) and the rated input power is 7.5 kW. The fan runs 16 hours a day for 300 days a year at 80 % speed on average when controlled by a VFD (with the same airflow requirement).

Explain how the VFD works (rectifier, DC link, inverter, V/f control) and give three problems that may arise with drives and how to avoid them. (15 marks)', 'A VFD first rectifies the incoming 50 Hz AC into DC, smooths it in a DC link with capacitors and then an inverter built from IGBTs makes three-phase AC of adjustable frequency and voltage by pulse-width modulation. In V/f control the voltage is changed in proportion to the frequency so the motor flux (and torque capacity) stays constant. Problems and remedies: harmonic currents drawn from the supply (fit a line reactor or harmonic filter); fast voltage edges stress the motor insulation and cables and cause bearing currents (use inverter-duty motors, output filters, short cables and shaft grounding rings); the motor fan cools poorly at low speed (limit low-speed running or fit a separate cooling fan); and electromagnetic interference (screened motor cable and good earthing).', null, '[{"point": "Block description: AC to DC rectifier, DC bus with capacitor, inverter with IGBTs by PWM, V/f ratio for constant flux", "marks": 7}, {"point": "Problems: harmonics (line reactor/ filter), motor insulation stress and cable length (output filter), bearing currents, motor heating at low speed (separate cooling), EMI (screened cable/ earthing)", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case5', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC5Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC5Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC5Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC5Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 5: Variable-speed drive for a ventilation fan
A ventilation fan in a dairy plant is driven by a 4-pole, 50 Hz induction motor of rated speed 1,440 rev/min through a damper. The plant manager proposes a variable-frequency drive (VFD) with PID control of room pressure, and an incremental encoder of 1,024 pulses per revolution on the motor shaft for speed feedback. The fan''s power varies with the cube of the speed (affinity law) and the rated input power is 7.5 kW. The fan runs 16 hours a day for 300 days a year at 80 % speed on average when controlled by a VFD (with the same airflow requirement).

Describe the PID control of room pressure with the VFD, the choice of sensor, and the protective features that should be set in the drive. (15 marks)', 'A differential-pressure transmitter (4-20 mA) measures the pressure difference between the room and the outside or adjacent area; the PID (in the drive or PLC) compares it with the set point and gives a frequency reference to the drive. The response is slow, so a PI controller with a moderate gain is used and tuned during commissioning; minimum and maximum frequencies and acceleration and deceleration ramps are set to avoid resonance, stalling and mechanical stress on the fan. Drive protections to be set: overcurrent, motor thermal overload, over- and under-voltage, drive overtemperature, stall prevention, earth fault, a hard-wired emergency stop and a bypass contactor so the fan can run directly from the supply if the drive fails.', null, '[{"point": "Differential pressure sensor between room and outside, transmitter 4-20 mA to PLC/ drive PID; set point; output as frequency reference", "marks": 6}, {"point": "Tuning and limits: minimum and maximum frequency, ramp times to avoid mechanical stress", "marks": 4}, {"point": "Protections: overcurrent, overload, over/ under voltage, overtemperature, stall, ground fault, emergency stop, bypass", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case5', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC5Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC5Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC5Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC5Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 6: Overpressure protection of a process vessel
A process vessel can reach a dangerous pressure if a feed valve fails open. A safety study has asked for a high-pressure trip (a safety instrumented function, SIF) that closes the feed valve. The dangerous undetected failure rate of the trip loop with one transmitter, one logic solver channel and one valve (a single, 1oo1, channel) is lambda_DU = 2 x 10^-6 per hour. The proof test interval T is 1 year (8,760 h). The simplified average probability of failure on demand is PFDavg = lambda_DU x T/2 for a 1oo1 arrangement and PFDavg = (lambda_DU x T)^2/3 for a 1oo2 arrangement (ignoring common cause), and the required SIL is SIL 3.

Calculate the PFDavg and the risk reduction factor of the 1oo1 and the 1oo2 arrangements and state the SIL each achieves (low-demand bands: SIL 2 is 10^-3 to 10^-2, SIL 3 is 10^-4 to 10^-3). (20 marks)', '1oo1: PFDavg = lambda_DU T/2 = 2 x 10^-6 x 8,760/2 = 8.76 x 10^-3. The risk reduction factor is 1/PFDavg = 114. This lies between 10^-3 and 10^-2, so the single channel achieves only SIL 2. 1oo2: lambda_DU T = 0.01752, so PFDavg = (0.01752)^2/3 = 1.02 x 10^-4, a risk reduction factor of about 9,770. This is just inside the SIL 3 band (10^-4 to 10^-3), so on this simplified calculation the 1oo2 arrangement meets SIL 3, while the single channel does not.', null, '[{"point": "1oo1: PFDavg = 2e-6 x 8,760/2 = 8.76 x 10^-3; RRF = 114; SIL 2", "marks": 6}, {"point": "1oo2: (2e-6 x 8,760)^2/3 = 1.02 x 10^-4; RRF = about 9,770; SIL 3 (just)", "marks": 8}, {"point": "Conclusion: 1oo1 does not meet SIL 3; the 1oo2 does on this simple calculation", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: IEC 61508-1 Tables 2 and 3 (SIL bands, low-demand PFDavg), confirmed from secondary summaries: Intertek, ''IEC 61508 demand modes'' https://www.intertek.com/blog/2026/04-01-iec-61508-understanding-demand-modes/ ; PR electronics SIL poster https://www.prelectronics.com/media/vzfoubbd/sil-poster-a1-2307.pdf (search summaries only, pages not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case6', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC6Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC6Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC6Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC6Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 6: Overpressure protection of a process vessel
A process vessel can reach a dangerous pressure if a feed valve fails open. A safety study has asked for a high-pressure trip (a safety instrumented function, SIF) that closes the feed valve. The dangerous undetected failure rate of the trip loop with one transmitter, one logic solver channel and one valve (a single, 1oo1, channel) is lambda_DU = 2 x 10^-6 per hour. The proof test interval T is 1 year (8,760 h). The simplified average probability of failure on demand is PFDavg = lambda_DU x T/2 for a 1oo1 arrangement and PFDavg = (lambda_DU x T)^2/3 for a 1oo2 arrangement (ignoring common cause), and the required SIL is SIL 3.

With a common-cause beta factor of 10 % the 1oo2 PFDavg is approximately (1 - beta)^2 x (lambda_DU T)^2/3 + beta x lambda_DU T/2. Calculate it, discuss whether SIL 3 is still met, and suggest two ways to improve it. (15 marks)', 'PFDavg = (1 - 0.1)^2 x 1.02 x 10^-4 + 0.1 x 8.76 x 10^-3 = 0.81 x 1.02 x 10^-4 + 8.76 x 10^-4 = 8.3 x 10^-5 + 8.76 x 10^-4 = 9.6 x 10^-4. This is still below 10^-3, so SIL 3 is just met, but with almost no margin: the common-cause term (8.76 x 10^-4) now dominates, which shows that redundancy alone does not give the whole benefit. Improvements: test the loop more often (a shorter proof-test interval reduces both terms), use diverse sensors or valves from different makes or technologies, separate impulse lines, power supplies and cable routes, increase the diagnostic coverage, or choose 2oo3 voting with better devices.', null, '[{"point": "PFD = 0.81 x 1.02e-4 + 0.1 x 8.76e-3 = 8.3e-5 + 8.76e-4 = 9.6e-4", "marks": 6}, {"point": "Still just in SIL 3 (below 10^-3) but with little margin; common cause dominates", "marks": 4}, {"point": "Improvements: shorter proof test interval, diverse/ different devices, separate impulse lines and power, better diagnostics (higher diagnostic coverage), 2oo3 voting", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: IEC 61508-1 Tables 2 and 3 (SIL bands, low-demand PFDavg), confirmed from secondary summaries: Intertek, ''IEC 61508 demand modes'' https://www.intertek.com/blog/2026/04-01-iec-61508-understanding-demand-modes/ ; PR electronics SIL poster https://www.prelectronics.com/media/vzfoubbd/sil-poster-a1-2307.pdf (search summaries only, pages not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case6', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC6Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC6Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC6Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC6Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 6: Overpressure protection of a process vessel
A process vessel can reach a dangerous pressure if a feed valve fails open. A safety study has asked for a high-pressure trip (a safety instrumented function, SIF) that closes the feed valve. The dangerous undetected failure rate of the trip loop with one transmitter, one logic solver channel and one valve (a single, 1oo1, channel) is lambda_DU = 2 x 10^-6 per hour. The proof test interval T is 1 year (8,760 h). The simplified average probability of failure on demand is PFDavg = lambda_DU x T/2 for a 1oo1 arrangement and PFDavg = (lambda_DU x T)^2/3 for a 1oo2 arrangement (ignoring common cause), and the required SIL is SIL 3.

Describe the architecture and good practice for the safety instrumented system: independence from the basic process control system, proof testing, bypass management and the use of the trip in the sequence of protection layers. (15 marks)', 'The safety instrumented system should be separate from the basic process control system: its own transmitters, logic solver (safety PLC) and final element, fail-safe design (the trip de-energises to close the valve) and independent power supply, so that a fault in the control system cannot disable the protection. It must be proof-tested at the interval assumed in the calculation, with a full functional test of the sensor, logic and valve (partial-stroke tests of the valve can be done between full tests), and the test results recorded. Bypasses must be locked, controlled by procedure and alarmed. The SIS is only one of the layers of protection that include good process design, the control system, alarms and operator action, the SIS, the relief valve and emergency response; each layer reduces the risk and the SIL needed from the SIS is chosen from the risk left after the other layers.', null, '[{"point": "Separate SIS: own sensors, logic solver, final element and power; independent of BPCS; fail-safe (de-energise to trip)", "marks": 6}, {"point": "Proof tests: periodic full functional test including valve stroke, partial stroke testing, records; bypasses controlled and alarmed", "marks": 5}, {"point": "Layers of protection: process design, BPCS, alarms/ operator, SIS, relief valve, emergency response", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: IEC 61508-1 Tables 2 and 3 (SIL bands, low-demand PFDavg), confirmed from secondary summaries: Intertek, ''IEC 61508 demand modes'' https://www.intertek.com/blog/2026/04-01-iec-61508-understanding-demand-modes/ ; PR electronics SIL poster https://www.prelectronics.com/media/vzfoubbd/sil-poster-a1-2307.pdf (search summaries only, pages not opened)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case6', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC6Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC6Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC6Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC6Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 7: SCADA for a rural water supply
A water board plans a SCADA system for 20 remote pump stations and reservoirs, each fitted with a remote terminal unit (RTU) that reports tank level, pump status, flow and a power-fail alarm and can start and stop the pump. The master station in the town office polls every RTU in turn over a serial radio network at 9,600 bit/s (10 bits per byte). Each poll sends an 8-byte request and receives a 30-byte reply, and each RTU needs a 50 ms turn-around (radio and processing) time before it answers.

Calculate the time for one poll of one RTU and for a complete cycle of 20 RTUs, and the update rate at the master; state two ways to shorten it. (15 marks)', 'Message length = 8 + 30 = 38 bytes = 380 bits (10 bits per byte), taking 380/9,600 = 39.6 ms. With the 50 ms turn-around the poll takes 89.6 ms. For 20 RTUs: 20 x 89.6 = 1,792 ms, about 1.8 s, so each station is updated about every 1.8 seconds - quite adequate for water levels. The cycle can be shortened by using a higher radio bit rate, by report-by-exception (an RTU sends only when something has changed), by shortening the replies, or by dividing the stations among two radio channels.', null, '[{"point": "Bits per poll = (8 + 30) x 10 = 380 bits; 380/9,600 = 39.6 ms", "marks": 5}, {"point": "Add turn-around 50 ms: 89.6 ms per RTU", "marks": 3}, {"point": "20 RTUs = 1.79 s per cycle (each station updated about every 1.8 s)", "marks": 4}, {"point": "Two ways: higher bit rate, report by exception/ shorter replies, several radio channels", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case7', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC7Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC7Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC7Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC7Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 7: SCADA for a rural water supply
A water board plans a SCADA system for 20 remote pump stations and reservoirs, each fitted with a remote terminal unit (RTU) that reports tank level, pump status, flow and a power-fail alarm and can start and stop the pump. The master station in the town office polls every RTU in turn over a serial radio network at 9,600 bit/s (10 bits per byte). Each poll sends an 8-byte request and receives a 30-byte reply, and each RTU needs a 50 ms turn-around (radio and processing) time before it answers.

Describe the main parts of the SCADA system (field instruments, RTU, communication, master station and HMI) and the alarms and trends the operator should have. (20 marks)', 'At each site, level transmitters, a flow meter and status contacts from the pump starter are wired to an RTU, which has digital and analogue inputs and outputs, a small program that keeps the site running if communication is lost, and a battery with a solar panel or mains supply. The data go through a communication link (radio, GSM or a wired link) using a standard protocol such as Modbus or DNP3. At the master station a server with a database (historian) and the HMI screens shows the tanks, pumps and alarms, lets authorised operators start and stop pumps and change set points, and records everything. The operator needs alarms for low and high level, pump fault, power failure and loss of communication, and trends of level, flow and pump running hours to plan operation and maintenance.', null, '[{"point": "Field: level transmitters, flow meter, status contacts, pump starters; RTU with I/O and logic, battery/ solar supply", "marks": 6}, {"point": "Communication options: radio, GSM, wired; protocol (e.g. Modbus/ DNP3)", "marks": 4}, {"point": "Master station: server, database/ historian, HMI screens, alarm management, remote access control", "marks": 5}, {"point": "Alarms: low level, high level, power fail, pump fault, communication loss; trends of level, flow and run time", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case7', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC7Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC7Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC7Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC7Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 7: SCADA for a rural water supply
A water board plans a SCADA system for 20 remote pump stations and reservoirs, each fitted with a remote terminal unit (RTU) that reports tank level, pump status, flow and a power-fail alarm and can start and stop the pump. The master station in the town office polls every RTU in turn over a serial radio network at 9,600 bit/s (10 bits per byte). Each poll sends an 8-byte request and receives a 30-byte reply, and each RTU needs a 50 ms turn-around (radio and processing) time before it answers.

Discuss the cyber-security and the reliability measures needed, including power and communication failures. (15 marks)', 'Security: use individual passwords and roles (operator, engineer), keep the SCADA network separate from the office network and the internet with a firewall, allow remote access only through a VPN, apply updates, switch off unused services, authenticate and (where the equipment allows) encrypt radio and GSM links, keep logs of all commands and make backups of the configuration. Reliability: each RTU keeps controlling its pump by local logic (for example start and stop levels) if the link fails; battery backup (with solar charging) keeps it running during power failures; spare radios and a redundant server or a standby master station avoid single points of failure; and lightning arresters and earthing protect equipment at exposed sites.', null, '[{"point": "Security: passwords/ roles, remote access via VPN/ firewall, update/ patch, separate from office network, logging, encrypted radio/ authentication", "marks": 7}, {"point": "Reliability: local control in RTU on communication loss, battery backup, spare radios, redundant server, regular backup, lightning protection", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case7', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC7Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC7Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC7Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC7Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 8: Speed governing of a hydro generating unit
A 10 MW hydro generator in an isolated grid has a turbine governor with a permanent droop of 4 % (full load change gives 4 % speed or frequency change) and a nominal frequency of 50 Hz. The operators observe large speed swings after load changes and the unit hunts when the governor gain is raised. The penstock is long, so a pressure surge (water hammer) occurs when the guide vanes are moved quickly.

Calculate the steady-state frequency change when the load rises by 25 % (2.5 MW) with the speed changer position fixed, and the load change needed to restore 50 Hz by changing the set point; state the meaning of droop. (15 marks)', 'With a 4 % droop, a 100 % change of load changes the frequency by 4 %; for a 25 % change the frequency falls by 0.04 x 0.25 = 1 % = 0.5 Hz, so it settles at 49.5 Hz. The operator (or load-frequency controller) restores 50 Hz by changing the speed-changer (set point) of the governor by the equivalent of 0.5 Hz, so that the unit picks up the new load at nominal frequency. Droop is the percentage change in speed from no load to full load; it gives each unit a definite share of the load when several units run in parallel, and it makes governing stable.', null, '[{"point": "Frequency drop = 0.04 x 0.25 x 50 = 0.5 Hz (49.5 Hz)", "marks": 6}, {"point": "To restore 50 Hz raise the speed-changer (set point) by 1 % of speed, i.e. 0.5 Hz equivalent", "marks": 4}, {"point": "Droop: percentage speed (frequency) change from no load to full load; allows load sharing between units", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case8', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC8Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC8Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC8Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC8Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 8: Speed governing of a hydro generating unit
A 10 MW hydro generator in an isolated grid has a turbine governor with a permanent droop of 4 % (full load change gives 4 % speed or frequency change) and a nominal frequency of 50 Hz. The operators observe large speed swings after load changes and the unit hunts when the governor gain is raised. The penstock is long, so a pressure surge (water hammer) occurs when the guide vanes are moved quickly.

Explain why a hydro governor needs a temporary (transient) droop and a limited rate of gate movement, with reference to the water-hammer effect, and describe the main components of an electro-hydraulic governor. (20 marks)', 'When the guide vanes are opened suddenly, the water in a long penstock cannot accelerate at once and the pressure at the turbine falls, so the power output first drops before it rises (a non-minimum-phase response); closing fast produces a pressure surge. A governor with only a high proportional gain would therefore make the unit hunt. A transient (temporary) droop gives the governor a large droop for fast changes, which reduces the gain at high frequencies and keeps the loop stable, while the permanent droop alone applies in the steady state; rate limits on the gate movement reduce the surge. An electro-hydraulic governor consists of a speed sensor (a toothed wheel or permanent-magnet generator), an electronic PID controller, an electro-hydraulic converter and a hydraulic servomotor moving the guide vanes, and a position transducer (for example an LVDT) giving gate position feedback.', null, '[{"point": "Water hammer: moving gates opens or closes the flow, a long penstock produces opposite initial response (non-minimum phase: power first falls when gates open); fast gate action causes surge and instability", "marks": 8}, {"point": "Temporary droop (transient compensation) reduces gain at high speed of change and gives stability; rate limiters", "marks": 5}, {"point": "Components: speed sensor (PMG/ toothed wheel), electronic controller (PID), electro-hydraulic converter/ servo, servomotor, gate mechanism, feedback transducer (LVDT)", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case8', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC8Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC8Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC8Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC8Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 8: Speed governing of a hydro generating unit
A 10 MW hydro generator in an isolated grid has a turbine governor with a permanent droop of 4 % (full load change gives 4 % speed or frequency change) and a nominal frequency of 50 Hz. The operators observe large speed swings after load changes and the unit hunts when the governor gain is raised. The penstock is long, so a pressure surge (water hammer) occurs when the guide vanes are moved quickly.

State the instrumentation and protection needed for over-speed and describe the checks made before synchronising the unit to the grid. (15 marks)', 'Over-speed protection is independent of the governor: a mechanical or electronic speed relay trips the unit at a set speed above rated speed (the value is set by the turbine manufacturer) and closes the guide vanes, the inlet valve and opens the generator breaker. Before synchronising to the grid, the generator must have the same voltage, frequency and phase sequence as the grid, and the phase angle difference must be close to zero when the breaker closes; this is done with a synchroscope and synchronising lamps or an automatic synchronising device with a synch-check relay, which blocks closing outside the permitted limits. The protection system is tested and the settings are recorded before the unit is placed on the grid.', null, '[{"point": "Over-speed: independent speed switches/ relays, trip to close guide vanes and inlet valve, emergency shutdown", "marks": 6}, {"point": "Synchronising: match voltage, frequency, phase sequence and phase angle (synchroscope/ synchro-check relay), then close breaker", "marks": 6}, {"point": "Record and test of protection; link to the case", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case8', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC8Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC8Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC8Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC8Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 9: Calibration of a pressure transmitter
A calibration laboratory tests a pressure transmitter (0-10 bar, 4-20 mA). A reference pressure standard is used, with readings taken at five points rising and then falling. Results:
Input (bar): 0 | 2.5 | 5 | 7.5 | 10
Rising output (mA): 4.02 | 8.05 | 12.06 | 16.04 | 20.03
Falling output (mA): 4.03 | 8.09 | 12.10 | 16.07 | 20.03
The manufacturer''s stated accuracy is +/-0.25 % of span (including linearity, hysteresis and repeatability).

Calculate the error at each point (rising and falling) in mA and as a percentage of the 16 mA span, and the hysteresis at each point; state the largest error and the largest hysteresis. (20 marks)', 'Expected outputs: 4, 8, 12, 16 and 20 mA. Rising errors: +0.02, +0.05, +0.06, +0.04, +0.03 mA (0.125, 0.31, 0.375, 0.25 and 0.19 % of the 16 mA span). Falling errors: +0.03, +0.09, +0.10, +0.07, +0.03 mA (0.19, 0.56, 0.625, 0.44 and 0.19 % of span). The largest error in the whole test is 0.10 mA = 0.625 % of span (at 5 bar falling). Hysteresis (falling minus rising at the same input) is 0.01, 0.04, 0.04, 0.03 and 0 mA; the largest is 0.04 mA = 0.25 % of span.', null, '[{"point": "Expected 4, 8, 12, 16, 20 mA", "marks": 2}, {"point": "Rising errors +0.02, +0.05, +0.06, +0.04, +0.03 mA; falling +0.03, +0.09, +0.10, +0.07, +0.03 mA", "marks": 6}, {"point": "Percent of span: largest rising 0.375 %, largest falling 0.625 % of span", "marks": 5}, {"point": "Hysteresis = falling - rising = 0.01, 0.04, 0.04, 0.03, 0 mA; maximum 0.04 mA = 0.25 % of span", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case9', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC9Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC9Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC9Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC9Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 9: Calibration of a pressure transmitter
A calibration laboratory tests a pressure transmitter (0-10 bar, 4-20 mA). A reference pressure standard is used, with readings taken at five points rising and then falling. Results:
Input (bar): 0 | 2.5 | 5 | 7.5 | 10
Rising output (mA): 4.02 | 8.05 | 12.06 | 16.04 | 20.03
Falling output (mA): 4.03 | 8.09 | 12.10 | 16.07 | 20.03
The manufacturer''s stated accuracy is +/-0.25 % of span (including linearity, hysteresis and repeatability).

Decide whether the transmitter meets its specification and describe the adjustment, the retest and what the calibration certificate should record. (15 marks)', 'The largest error is 0.625 % of span, more than the allowed 0.25 %, so the transmitter does not meet its specification as found (and the hysteresis alone uses up all the allowance). The technician should trim the zero (4 mA at 0 bar) and span (20 mA at 10 bar) and repeat the five-point test upward and downward. The errors are largest in the middle of the range and small at 0 and 10 bar, so a zero and span trim will not remove the mid-range error (which suggests non-linearity or hysteresis from the sensor); if the retest still fails, the unit is repaired or replaced. The certificate should record the instrument identification, the reference standard and its traceability to a national standard with its uncertainty, the ambient conditions, the as-found and the as-left results, the date, the name of the technician and the next calibration due date.', null, '[{"point": "Does not meet +/-0.25 % because max error 0.625 % of span (and hysteresis equals the whole allowance)", "marks": 5}, {"point": "Adjust: trim zero and span, retest; the span error alone is small, but errors of up to 0.10 mA in the middle (nonlinearity/ hysteresis) may not be correctable; repair/ replace", "marks": 5}, {"point": "Certificate: instrument ID, standard used and its traceability, uncertainty, as-found and as-left data, date, technician, next due date", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case9', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC9Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC9Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC9Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC9Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 9: Calibration of a pressure transmitter
A calibration laboratory tests a pressure transmitter (0-10 bar, 4-20 mA). A reference pressure standard is used, with readings taken at five points rising and then falling. Results:
Input (bar): 0 | 2.5 | 5 | 7.5 | 10
Rising output (mA): 4.02 | 8.05 | 12.06 | 16.04 | 20.03
Falling output (mA): 4.03 | 8.09 | 12.10 | 16.07 | 20.03
The manufacturer''s stated accuracy is +/-0.25 % of span (including linearity, hysteresis and repeatability).

Explain how the calibration interval of such a transmitter should be chosen, and what the plant should do about measurements made while it was out of tolerance. (15 marks)', 'The interval is based on the drift history of the instrument (if it has been within tolerance with a safe margin at several calibrations the interval can be lengthened; if not it is shortened), on how critical the measurement is (safety, product quality or billing need shorter intervals), on the service conditions (vibration, temperature, corrosive process) and on the manufacturer''s advice. When an instrument is found out of tolerance, the plant must review what was measured or controlled since the last good calibration, decide whether any product or decision needs to be re-examined or recalled, record the result in the quality system and take corrective action (repair, a shorter interval or a better instrument).', null, '[{"point": "Interval factors: stability history/ drift, criticality (safety, quality, custody), service conditions, manufacturer advice, results of earlier calibrations (extend or shorten)", "marks": 8}, {"point": "Out of tolerance: assess the impact on product/ process since the last good calibration, quarantine/ recheck products, record, corrective action", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case9', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC9Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC9Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC9Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC9Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 10: Temperature control of a cold room
A cold room for storing dairy products is to be held at 4 degC (+/-1 degC) by an on/off controller with a dead band (the compressor starts at 5 degC and stops at 3 degC). The room contents and air have an effective thermal capacity of 1,200 kJ/K. The heat gain from the surroundings and the door openings is 3 kW and the refrigeration capacity is 8 kW. A temperature sensor is mounted near the door and the owner complains that the temperature swings by more than +/-1 degC and that the compressor starts too often.

Calculate the compressor on-time, the off-time, the cycle time, the duty (percentage on) and the number of starts per hour. (20 marks)', 'Heat to be removed (or gained) across the dead band = 2 K x 1,200 kJ/K = 2,400 kJ. Compressor ON: net cooling = 8 - 3 = 5 kW, so on-time = 2,400/5 = 480 s (8 min). Compressor OFF: the room warms at 3 kW, so off-time = 2,400/3 = 800 s (13.3 min). Cycle time = 1,280 s = 21.3 min; duty = 480/1,280 = 37.5 %; starts per hour = 3,600/1,280 = 2.8, a low number which is acceptable for the compressor.', null, '[{"point": "Dead band 2 K x 1,200 = 2,400 kJ", "marks": 4}, {"point": "On: net cooling 8 - 3 = 5 kW: 2,400/5 = 480 s", "marks": 4}, {"point": "Off: heat gain 3 kW: 2,400/3 = 800 s", "marks": 4}, {"point": "Cycle = 1,280 s = 21.3 min; duty = 480/1,280 = 37.5 %", "marks": 4}, {"point": "Starts per hour = 3,600/1,280 = 2.8", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case10', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC10Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC10Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC10Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC10Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 10: Temperature control of a cold room
A cold room for storing dairy products is to be held at 4 degC (+/-1 degC) by an on/off controller with a dead band (the compressor starts at 5 degC and stops at 3 degC). The room contents and air have an effective thermal capacity of 1,200 kJ/K. The heat gain from the surroundings and the door openings is 3 kW and the refrigeration capacity is 8 kW. A temperature sensor is mounted near the door and the owner complains that the temperature swings by more than +/-1 degC and that the compressor starts too often.

Suggest the reasons why the temperature swings by more than the dead band and the compressor starts too often in practice, and how the control can be improved. (15 marks)', 'A sensor mounted near the door reads warm air each time the door is opened, so the controller starts the compressor too early and too often, while a sensor with a large lag or a position far from the evaporator may make the temperature overshoot the dead band in the other direction. Defrost cycles, loads of warm products and the small thermal mass of the air also make the real temperature swing. Improvements: place the sensor away from the door in the airflow, or average two sensors (return air and product simulator); add compressor protection timers (minimum on and off times); widen or narrow the dead band to suit; use a PID controller with a variable-speed compressor or an electronic expansion valve to hold the temperature steadily; and add door switches or an air curtain to reduce heat gain.', null, '[{"point": "Causes: sensor position near the door (reads air not product), sensor lag/ lag of cold from evaporator, door openings, defrost cycles, short dead band, undersized thermal mass", "marks": 8}, {"point": "Improvements: sensor location/ averaging, add timers (minimum off/ on time), PID/ variable-speed compressor, evaporator fan control, door switch/ air curtain", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case10', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC10Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC10Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC10Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC10Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 10: Temperature control of a cold room
A cold room for storing dairy products is to be held at 4 degC (+/-1 degC) by an on/off controller with a dead band (the compressor starts at 5 degC and stops at 3 degC). The room contents and air have an effective thermal capacity of 1,200 kJ/K. The heat gain from the surroundings and the door openings is 3 kW and the refrigeration capacity is 8 kW. A temperature sensor is mounted near the door and the owner complains that the temperature swings by more than +/-1 degC and that the compressor starts too often.

Describe the other instruments needed for a safe and efficient cold room: alarm, humidity, door and defrost control, and the data logging needed for food safety records. (15 marks)', 'A high-temperature alarm (with a delay to avoid false alarms from door openings) and a low-temperature alarm should sound locally and, if possible, send an SMS or signal to a person on duty. A humidity sensor shows whether the product will dry out or the walls will sweat; the defrost of the evaporator is controlled by a timer ended by a temperature sensor on the coil; evaporator fans are stopped during defrost and when the door is open; a door switch turns on the light and may pause the fans. A calibrated data logger records the room temperature (and, if needed, the product temperature) so that the plant can show that milk and dairy products were held at the right temperature; sensors are checked against a reference at set intervals, and a backup power or generator changeover prevents loss of product in a power failure.', null, '[{"point": "High/ low temperature alarm with delay and remote notification (SMS/ buzzer)", "marks": 4}, {"point": "Humidity sensor, defrost control (timer/ temperature termination), fan control, door switch/ light", "marks": 5}, {"point": "Data logger with calibrated sensors for record keeping, periodic calibration; backup power", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case10', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC10Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC10Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC10Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC10Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 11: A wireless weather and water-level monitoring station
An agency plans to place battery- and solar-powered wireless stations at remote high-altitude sites to measure air temperature, rainfall, snow depth and the level of a lake, and to send data by a long-range low-power radio link to a gateway that forwards it by mobile network. Each node''s average power consumption (sensors, microcontroller and radio) is 120 mW at 12 V. The site receives 4 peak sun hours per day on average. The nodes must continue to work for 5 days with no sun, and the battery must not be discharged below 50 %. Use a solar-system derating (loss) factor of 0.7.

Calculate the daily energy use, the battery capacity (Wh and Ah at 12 V) for 5 days of autonomy with 50 % allowable depth of discharge, and the solar panel rating. (20 marks)', 'Daily energy = 0.120 W x 24 h = 2.88 Wh. For 5 days = 14.4 Wh usable; with 50 % depth of discharge allowed the battery must store 14.4/0.5 = 28.8 Wh, which is 28.8/12 = 2.4 Ah at 12 V (a standard 7 Ah battery would be used, giving a margin for cold-weather loss of capacity). Solar panel rating = daily energy/(peak sun hours x derating) = 2.88/(4 x 0.7) = 1.03 W; in practice a panel of about 5 W is chosen so that the battery recharges quickly after cloudy spells and to allow for snow cover and ageing.', null, '[{"point": "Daily energy = 0.12 x 24 = 2.88 Wh", "marks": 4}, {"point": "5 days = 14.4 Wh; with 50 % depth of discharge, battery = 28.8 Wh", "marks": 6}, {"point": "Capacity = 28.8/12 = 2.4 Ah", "marks": 3}, {"point": "Panel = 2.88/(4 x 0.7) = 1.03 W, so select a larger panel (e.g. 5 W) to recharge quickly after cloudy periods", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case11', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC11Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC11Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC11Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC11Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 11: A wireless weather and water-level monitoring station
An agency plans to place battery- and solar-powered wireless stations at remote high-altitude sites to measure air temperature, rainfall, snow depth and the level of a lake, and to send data by a long-range low-power radio link to a gateway that forwards it by mobile network. Each node''s average power consumption (sensors, microcontroller and radio) is 120 mW at 12 V. The site receives 4 peak sun hours per day on average. The nodes must continue to work for 5 days with no sun, and the battery must not be discharged below 50 %. Use a solar-system derating (loss) factor of 0.7.

Describe the sensors, the signal conditioning and data-logging arrangement, and the measures to protect the station from lightning, snow, ice and animals. (15 marks)', 'Sensors: a platinum RTD or thermistor for air temperature in a radiation shield; a tipping-bucket rain gauge (with heating, or a different design, for snow); an ultrasonic snow-depth sensor above the ground; and a submersible pressure transmitter or radar sensor for the lake level. The microcontroller reads them through signal-conditioning circuits and an ADC, time-stamps the data, stores it in a logger memory and sends it by the radio. Protection: a good earthing system with surge arresters on the mast, the antenna cable and the sensor leads against lightning; a weatherproof enclosure (high IP rating) with a desiccant; sensors mounted at the right height above expected snow depth; ice-resistant materials; cable ducts to protect against animals; and a fence or a hard mount to protect against damage and theft.', null, '[{"point": "Sensors: temperature (RTD/ thermistor in radiation shield), tipping-bucket rain gauge, ultrasonic snow depth, pressure/ ultrasonic level for lake; signal conditioning, ADC, logger with time stamp", "marks": 7}, {"point": "Protection: surge arresters and earthing, heater/ shielding of rain gauge, sensors on mast above snow level, enclosure IP rated, cable protection, fencing", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case11', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC11Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC11Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC11Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC11Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 11: A wireless weather and water-level monitoring station
An agency plans to place battery- and solar-powered wireless stations at remote high-altitude sites to measure air temperature, rainfall, snow depth and the level of a lake, and to send data by a long-range low-power radio link to a gateway that forwards it by mobile network. Each node''s average power consumption (sensors, microcontroller and radio) is 120 mW at 12 V. The site receives 4 peak sun hours per day on average. The nodes must continue to work for 5 days with no sun, and the battery must not be discharged below 50 %. Use a solar-system derating (loss) factor of 0.7.

Discuss the choice of communication link (long-range low-power radio, satellite, mobile network) and the data checking needed so that the observations can be relied on. (15 marks)', 'A long-range low-power radio is suitable for a small amount of data and needs very little energy, but the range depends on the terrain and line of sight, so a repeater may be needed on a ridge; the data then goes through a gateway to the mobile network. Where there is no mobile coverage a satellite link can be used, but it costs more and needs more power. The decision depends on the distance, the power budget, the cost and the importance of real-time data (for example for flood or lake warnings). For reliable observations the system should apply range and rate-of-change checks to every reading, flag missing or suspect data, keep a local copy in the logger, compare with a neighbouring station, calibrate the sensors at set intervals and make planned maintenance visits.', null, '[{"point": "Link choice: range, power, cost, coverage, data volume, reliability; gateway to mobile or satellite where there is no network", "marks": 7}, {"point": "Data quality: range and rate-of-change checks, timestamp, redundancy, regular calibration, maintenance visits, flag missing/ bad data", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case11', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC11Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC11Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC11Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC11Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 12: pH neutralisation of an acidic waste stream
A dairy plant neutralises an acidic cleaning-waste stream of 10 m3/h at pH 3 (strong acid) by adding 1 mol/L sodium hydroxide (a strong base) in a mixed tank, to reach pH 7 before discharge. A pH controller operates a metering pump on the reagent line. The operators find that the pH oscillates between about 5 and 9 even when the controller gain is small, and the sensor is sometimes slow to respond.

Calculate the amount of acid in mol/h, the theoretical flow of 1 mol/L sodium hydroxide needed for neutral pH, and the pH after adding 9.9 L/h, 10.0 L/h and 10.1 L/h (ignore buffering and the small volume change). (20 marks)', 'At pH 3 the hydrogen-ion concentration is 10^-3 mol/L, so the acid in 10 m3/h = 10,000 L x 10^-3 = 10 mol/h. One mol/L sodium hydroxide must therefore be added at 10 L/h. With 9.9 L/h, 0.1 mol/h of acid remains in about 10,000 L: [H+] = 10^-5 mol/L, so pH = 5. At 10.0 L/h the stream is neutral (pH 7). At 10.1 L/h the excess base is 0.1 mol/h, so [OH-] = 10^-5 and pH = 9. So a change of only 1 % in the reagent flow (0.1 L/h) moves the pH over 4 units.', null, '[{"point": "Acid: 10,000 L/h x 10^-3 mol/L = 10 mol/h", "marks": 5}, {"point": "Base needed = 10 mol/h = 10 L/h of 1 mol/L", "marks": 5}, {"point": "9.9 L/h: excess acid 0.1 mol/h in about 10,000 L = 10^-5 mol/L, pH 5", "marks": 4}, {"point": "10.0 L/h: pH 7; 10.1 L/h: excess base 10^-5, pOH 5, pH 9", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case12', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC12Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC12Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC12Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC12Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 12: pH neutralisation of an acidic waste stream
A dairy plant neutralises an acidic cleaning-waste stream of 10 m3/h at pH 3 (strong acid) by adding 1 mol/L sodium hydroxide (a strong base) in a mixed tank, to reach pH 7 before discharge. A pH controller operates a metering pump on the reagent line. The operators find that the pH oscillates between about 5 and 9 even when the controller gain is small, and the sensor is sometimes slow to respond.

Explain why the pH loop is difficult to control and suggest three measures to improve the control (e.g. nonlinear control, mixing, staged neutralisation, feedforward). (15 marks)', 'The pH response to reagent is a steep S-shaped titration curve: near neutral, a very small change in reagent gives a very large change in pH (high process gain), while far from neutral much reagent is needed to change the pH. A fixed-gain controller tuned for the sensitive region is too slow elsewhere, and one tuned for the flat region oscillates near pH 7. Improvements: use a nonlinear (characterising) controller or gain scheduling that lowers the gain near the set point; neutralise in two stages, a coarse first stage with a large reagent flow, then a fine second stage with a small reagent flow so that the gain is smaller; improve mixing and reduce the volume between the pump and the sensor to cut dead time; use feedforward from the inlet flow (and its pH) to set the reagent flow, with the pH loop as a trim; and use a metering pump with a fine turn-down.', null, '[{"point": "Titration curve is highly nonlinear: gain is very high near pH 7 and low away from it, so a fixed-gain controller oscillates", "marks": 5}, {"point": "Measures: gain scheduling/ nonlinear characterisation of controller output, two-stage neutralisation (coarse then fine), good mixing/ small dead time, feedforward from inlet flow/ pH, valve/ pump with fine resolution", "marks": 10}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case12', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC12Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC12Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC12Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC12Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 12: pH neutralisation of an acidic waste stream
A dairy plant neutralises an acidic cleaning-waste stream of 10 m3/h at pH 3 (strong acid) by adding 1 mol/L sodium hydroxide (a strong base) in a mixed tank, to reach pH 7 before discharge. A pH controller operates a metering pump on the reagent line. The operators find that the pH oscillates between about 5 and 9 even when the controller gain is small, and the sensor is sometimes slow to respond.

Describe the maintenance and calibration of the pH sensor, and the safety measures for handling the caustic reagent and the discharge limit alarm. (15 marks)', 'Electrodes become coated and slow with use, so they should be cleaned regularly, calibrated at least with two buffer solutions (for example pH 4 and 7 or 7 and 10), checked against a reference sample, kept wet when not in use, and replaced when the slope or response time is poor; the temperature compensation must be working. Safety: caustic soda burns skin and eyes, so personnel need gloves, goggles and eye-wash facilities, the reagent tank is placed in a bund with correct labels, and the pump is interlocked to stop on very high pH. An alarm for pH outside the discharge limits and a hold tank or recirculation to keep non-compliant effluent from being released add protection.', null, '[{"point": "Sensor: clean electrode, calibrate with buffers (two-point) regularly, replace aged electrode, keep wet, check reference junction, temperature compensation", "marks": 7}, {"point": "Safety: handling caustic (PPE, eye wash, bunded storage, labels), interlock to stop reagent on high pH, discharge alarm/ hold tank", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case12', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC12Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC12Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC12Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC12Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 13: A packaging conveyor with product counting and rejection
A packing line moves bottles on a belt at 0.5 m/s. Bottles are spaced 0.25 m apart (centre to centre) and each is about 0.10 m wide. A photoelectric sensor counts bottles; a vision camera 1.2 m before a reject solenoid (pusher) checks the bottle cap and a PLC rejects bad bottles. Twelve bottles are packed in each carton. The PLC scan time is 20 ms.

Calculate the production rate (bottles per minute and cartons per minute), the time for which one bottle blocks the photoelectric beam, and check whether a 20 ms PLC scan can count every bottle reliably. (15 marks)', 'Bottles pass at 0.5 m/s divided by the 0.25 m spacing = 2 bottles per second = 120 per minute, so 10 cartons of 12 per minute. A 0.10 m wide bottle blocks the beam for 0.10/0.5 = 0.2 s = 200 ms, and the gap between bottles (0.25 - 0.10 = 0.15 m) lasts 0.15/0.5 = 300 ms. A scan of 20 ms is ten times shorter than the shortest signal (200 ms), so the PLC will see every pulse and count reliably, provided the sensor is mounted firmly and the input filter time is set below about 20 ms; for much faster lines a high-speed counter input would be needed.', null, '[{"point": "Rate = 0.5/0.25 = 2 bottles/s = 120 per min; cartons = 10 per min", "marks": 5}, {"point": "Beam blocked time = 0.10/0.5 = 0.2 s = 200 ms", "marks": 4}, {"point": "Scan 20 ms is much shorter (about 1/10) than the 200 ms pulse and the gap, so each bottle is seen; consider gaps too (0.15 m/0.5 = 300 ms)", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case13', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC13Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC13Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC13Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC13Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 13: A packaging conveyor with product counting and rejection
A packing line moves bottles on a belt at 0.5 m/s. Bottles are spaced 0.25 m apart (centre to centre) and each is about 0.10 m wide. A photoelectric sensor counts bottles; a vision camera 1.2 m before a reject solenoid (pusher) checks the bottle cap and a PLC rejects bad bottles. Twelve bottles are packed in each carton. The PLC scan time is 20 ms.

Calculate the delay between detecting a faulty bottle at the camera and firing the pusher, and the allowable timing error if the pusher must hit the bottle within +/-0.05 m; explain how an encoder improves this. (20 marks)', 'Time for a bottle to travel from the camera to the pusher = 1.2 m / 0.5 m/s = 2.4 s, so the PLC fires the pusher 2.4 s after the fault is detected. A position error of +/-0.05 m corresponds to a timing error of 0.05/0.5 = 0.1 s = 100 ms, so the 20 ms scan time is adequate. If the belt speed varies (starts, stops, load changes), a fixed time delay will miss. An incremental encoder on the belt roller gives pulses proportional to the distance travelled; the PLC uses the encoder count (not time) to follow the bottle, for example by storing the pulse count at detection and firing when the count has increased by the number of pulses for 1.2 m. A shift register or FIFO queue can track many bottles at once.', null, '[{"point": "Delay = distance/speed = 1.2/0.5 = 2.4 s", "marks": 6}, {"point": "Allowable timing error = 0.05/0.5 = 0.1 s = 100 ms", "marks": 5}, {"point": "Encoder: counts belt distance, so rejection is by position (e.g. shift register/ tracking) and is independent of belt speed variations", "marks": 5}, {"point": "Use a bit shift or FIFO per bottle position to track the bad bottle", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case13', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC13Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC13Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC13Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC13Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 13: A packaging conveyor with product counting and rejection
A packing line moves bottles on a belt at 0.5 m/s. Bottles are spaced 0.25 m apart (centre to centre) and each is about 0.10 m wide. A photoelectric sensor counts bottles; a vision camera 1.2 m before a reject solenoid (pusher) checks the bottle cap and a PLC rejects bad bottles. Twelve bottles are packed in each carton. The PLC scan time is 20 ms.

Describe the sequence of the carton packing logic with the sensors and actuators, and the safety features needed on the line (guards, emergency stop, interlocks). (15 marks)', 'Packing sequence: the counter counts good bottles; when it reaches 12 a gate or diverter stops the incoming bottles for a moment; a sensor confirms that an empty carton is in place; a pusher or gripper loads the 12 bottles in the carton; after a limit switch confirms completion, the carton moves on to sealing, the counter is reset to zero, and the gate reopens. Faults (no carton, jam, low air pressure) stop the sequence and show an alarm. Safety: guards on moving parts fitted with interlock switches, hard-wired emergency-stop buttons along the line through a safety relay (not only through the PLC), lock-out and tag-out for maintenance, light curtains at open loading areas, a warning beacon, and a controlled restart only after a manual reset.', null, '[{"point": "Sequence: count 12 bottles, stop/ divert, carton positioned/ detected, pusher/ gripper loads, carton sealed/ released, counter reset; start/ stop logic", "marks": 7}, {"point": "Safety: guards with interlock switches, E-stop circuit (hard-wired safety relay), lockout, light curtain, warning beacon, safe restart", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case13', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC13Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC13Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC13Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC13Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 14: An industrial Ethernet network for a processing plant
A processing plant is connecting 50 field devices (PLCs, drives and remote I/O) to a supervisory computer over a 100 Mbit/s Ethernet network using Modbus TCP. Each device sends a 200-byte message every 100 ms. The plant also has an office network and the management wants to see production data and allow vendor remote support. Recently the network slowed down and one PLC lost communication; the cause was unknown.

Calculate the average network load as a percentage of the 100 Mbit/s capacity and state whether the load is a likely cause of the slow-down; list four other causes of loss of communication. (15 marks)', 'Total data per second = 50 devices x 200 bytes x 8 bits x 10 messages per second = 800,000 bit/s = 0.8 Mbit/s. This is 0.8 % of 100 Mbit/s, so the traffic itself is very small and cannot explain the slow-down (message overheads would raise it only slightly). Other likely causes: a network loop or a broadcast storm from a faulty device or switch; a damaged cable, loose connector or bad crimp; two devices with the same IP address; a failing switch, overheating or a power-supply problem; electrical noise from drives near unshielded cable; or a wrong configuration such as a mismatch in speed and duplex.', null, '[{"point": "Data rate = 50 x 200 bytes x 8 bits/0.1 s = 800 kbit/s", "marks": 6}, {"point": "Load = 0.8/100 = 0.8 %: not the cause", "marks": 3}, {"point": "Other causes: loop/ broadcast storm, faulty cable/ connector, duplicate IP address, switch fault/ overheating, electrical noise, power failure, misconfiguration", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case14', 1, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC14Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC14Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC14Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC14Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 14: An industrial Ethernet network for a processing plant
A processing plant is connecting 50 field devices (PLCs, drives and remote I/O) to a supervisory computer over a 100 Mbit/s Ethernet network using Modbus TCP. Each device sends a 200-byte message every 100 ms. The plant also has an office network and the management wants to see production data and allow vendor remote support. Recently the network slowed down and one PLC lost communication; the cause was unknown.

Describe how you would find the fault: the tools and the step-by-step approach to locate the cause. (15 marks)', 'First ask what changed and what exactly failed. Check the link and activity LEDs on the PLC and the switch port; ping the PLC from the supervisory computer and from a laptop connected to the same switch to see whether the fault is in the device, the cable or the switch. Look at the managed switch for port error counters, speed and duplex settings and the MAC address table for duplicate addresses; test the cable with a cable tester and check connectors, shield earth and routing near drives. Use a protocol analyser (packet capture) to look for a broadcast storm, repeated retransmissions or Modbus exceptions. Isolate sections by disconnecting part of the network until the problem disappears, replace the suspected part, and record the cause and the remedy.', null, '[{"point": "Steps: check LEDs/ link status, ping, check IP conflicts, switch port statistics/ error counters, cable tester, replace suspected parts, packet capture (Wireshark) for broadcast storms", "marks": 8}, {"point": "Isolate segments by unplugging, check recent changes, record findings", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case14', 2, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC14Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC14Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC14Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC14Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE STUDY 14: An industrial Ethernet network for a processing plant
A processing plant is connecting 50 field devices (PLCs, drives and remote I/O) to a supervisory computer over a 100 Mbit/s Ethernet network using Modbus TCP. Each device sends a 200-byte message every 100 ms. The plant also has an office network and the management wants to see production data and allow vendor remote support. Recently the network slowed down and one PLC lost communication; the cause was unknown.

Propose a network design that separates the plant network from the office network and allows vendor remote support safely, including the main cyber-security measures. (20 marks)', 'Put the control devices on their own VLAN or subnet behind an industrial firewall, with a demilitarised zone (DMZ) between the plant and the office network where the historian and data-sharing servers sit, so management can see production data without direct access to the PLCs. For vendor support, give a VPN account with strong authentication (preferably two-factor) that is enabled only for a limited time on request, route the session through a jump server that logs what the vendor does, and never expose PLCs directly to the internet. Further measures: change default passwords, switch off unused switch ports and services, keep a patching and update plan, keep verified backups of the PLC and drive programs, control the use of USB drives and laptops, and train staff. The IEC 62443 series of standards is the international reference for industrial cybersecurity and can be used as a framework.', null, '[{"point": "Segmentation: separate VLANs/ subnets for control and office; industrial firewall/ DMZ between plant and office/ internet", "marks": 7}, {"point": "Remote support: VPN with strong authentication, time-limited accounts, logging, jump server, no direct internet access to PLCs", "marks": 7}, {"point": "Other: change default passwords, disable unused ports/ services, patching plan, backups of PLC programs, USB control, awareness; reference to standard IEC 62443 series (industrial cybersecurity) with caution", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'instrumentation-and-control-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Instrumentation and Control Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-icenew2-case14', 3, null, null, (select id from public.specialisations where code = 'instrumentation-control-engineering'), null)
  returning id
)
insert into me_q select 'NC14Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC14Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC14Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC14Q3';
commit;

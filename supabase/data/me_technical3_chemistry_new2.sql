-- ME Paper III (Technical, Chemistry): new questions, batch 2: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'chemistry', 'Chemistry' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'chemistry') is null then raise exception 'unknown specialisation chemistry'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on gases.

a) State Charles''s law. (1 mark)', 'a) Charles''s law: for a fixed amount of gas at constant pressure, the volume is directly proportional to the absolute temperature in kelvin (V / T = constant).', null, '[{"point": "At constant pressure the volume of a fixed amount of gas is directly proportional to its absolute (kelvin) temperature", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns1', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS1a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on gases.

b) A 2.0 L sample of an ideal gas at 27 °C is heated to 127 °C at constant pressure. Calculate its new volume. (2 marks)', 'b) The temperatures must be in kelvin: T1 = 27 + 273 = 300 K and T2 = 127 + 273 = 400 K. V2 = V1 x T2 / T1 = 2.0 x 400 / 300 = 2.67 L. (Using Celsius values would give a wrong answer.)', null, '[{"point": "Temperatures converted to kelvin: T1 = 300 K, T2 = 400 K (1 mark)", "marks": 1}, {"point": "V2 = V1 x T2 / T1 = 2.0 x 400 / 300 = 2.67 L (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns1', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS1b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on gases.

c) Calculate how many times faster methane (M = 16) effuses than sulphur dioxide (M = 64) under the same conditions, and name the law you use. (2 marks)', 'c) Graham''s law of effusion says the rate of effusion of a gas is inversely proportional to the square root of its molar mass. Rate(CH4) / Rate(SO2) = sqrt(M(SO2) / M(CH4)) = sqrt(64 / 16) = sqrt(4) = 2. Methane effuses twice as fast as sulphur dioxide.', null, '[{"point": "Graham''s law of effusion: rate is inversely proportional to the square root of molar mass (1 mark)", "marks": 1}, {"point": "rate ratio = sqrt(64/16) = 2, so methane is twice as fast (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns1', 3, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS1c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on chemical kinetics.

a) Define the order of a reaction and state the unit of the rate constant of a first-order reaction. (1 mark)', 'a) The order of a reaction is the sum of the powers to which the concentration terms are raised in the experimentally determined rate law (rate = k[A]^m[B]^n, order = m + n). For a first-order reaction, rate = k[A], so the unit of k is time to the power minus one, e.g. min-1 or s-1.', null, '[{"point": "Order = the sum of the powers of the concentration terms in the experimentally found rate law; unit of first-order k is min-1 (or s-1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns2', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS2a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on chemical kinetics.

b) A first-order reaction has a rate constant of 0.0231 min-1. Calculate its half-life and the time taken for 87.5% of the reactant to react. (2 marks)', 'b) For a first-order reaction t1/2 = 0.693 / k = 0.693 / 0.0231 = 30 min. When 87.5% has reacted, 12.5% (= 1/8 = (1/2)^3) remains, so three half-lives are needed: t = 3 x 30 = 90 min.', null, '[{"point": "t1/2 = 0.693 / k = 0.693 / 0.0231 = 30 min (1 mark)", "marks": 1}, {"point": "87.5% reacted leaves 12.5% = 1/8, i.e. 3 half-lives, so t = 3 x 30 = 90 min (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns2', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS2b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on chemical kinetics.

c) Explain, using the Arrhenius equation, why a small rise in temperature increases the rate of a reaction greatly. (2 marks)', 'c) The Arrhenius equation is k = A e^(-Ea / RT). Since T is in the exponent, a small increase in T makes the term Ea/RT smaller, and k grows exponentially. In molecular terms, the fraction of molecules whose energy is at least the activation energy Ea increases sharply with temperature (Maxwell-Boltzmann distribution), although the average energy changes only slightly. Near room temperature the rate roughly doubles for a 10 K rise.', null, '[{"point": "Arrhenius equation k = A e^(-Ea/RT): temperature appears in the exponent (1 mark)", "marks": 1}, {"point": "a small rise in T raises the fraction of molecules with energy of at least Ea sharply, so k and the rate rise (about doubling for each 10 K near room temperature) (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns2', 3, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS2c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS2c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on chemical equilibrium.

a) State Le Chatelier''s principle. (1 mark)', 'a) Le Chatelier''s principle: when a change of concentration, pressure (volume) or temperature is imposed on a system at equilibrium, the system shifts in the direction that tends to oppose (reduce) the change.', null, '[{"point": "If a system at equilibrium is disturbed (change in concentration, pressure or temperature), it shifts in the direction that opposes the change", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns3', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS3a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on chemical equilibrium.

b) For N2O4(g) <-> 2NO2(g), 0.40 mol/L of N2O4 is placed in a vessel and at equilibrium [NO2] = 0.12 mol/L. Calculate Kc. (2 marks)', 'b) 2 mol of NO2 form from 1 mol of N2O4, so 0.12 / 2 = 0.06 mol/L of N2O4 has reacted and [N2O4] at equilibrium = 0.40 - 0.06 = 0.34 mol/L. Kc = [NO2]^2 / [N2O4] = (0.12)^2 / 0.34 = 0.0144 / 0.34 = 0.042 mol/L.', null, '[{"point": "[N2O4] used = 0.12 / 2 = 0.06, so [N2O4] at equilibrium = 0.34 mol/L (1 mark)", "marks": 1}, {"point": "Kc = [NO2]^2 / [N2O4] = 0.0144 / 0.34 = 0.042 mol/L (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns3', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS3b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on chemical equilibrium.

c) The forward reaction is endothermic. State, with a reason, the effect on the equilibrium of (i) raising the temperature, (ii) raising the pressure by compressing the vessel. (2 marks)', 'c) (i) The forward reaction absorbs heat, so raising the temperature shifts the equilibrium to the right (more NO2) and the value of Kc rises. (ii) There is 1 mol of gas on the left and 2 mol on the right. Compressing the vessel raises the pressure, and the system shifts to the side with fewer moles of gas, the left, so more N2O4 forms (Kc itself is unchanged).', null, '[{"point": "(i) Higher temperature favours the endothermic forward reaction: more NO2, Kc increases (1 mark)", "marks": 1}, {"point": "(ii) Higher pressure favours the side with fewer gas moles (N2O4), the equilibrium shifts to the left (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns3', 3, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS3c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on buffer solutions.

a) What is a buffer solution? Name the two kinds of buffer. (1 mark)', 'a) A buffer solution resists a change in pH when small amounts of acid or base are added. An acidic buffer is a weak acid with its salt (e.g. CH3COOH / CH3COONa); a basic buffer is a weak base with its salt (e.g. NH3 / NH4Cl).', null, '[{"point": "A solution that resists a change of pH on adding small amounts of acid or base; acidic buffer (weak acid + its salt) and basic buffer (weak base + its salt)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns4', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS4a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on buffer solutions.

b) Calculate the pH of a buffer containing 0.30 mol/L NH3 and 0.20 mol/L NH4Cl. (Kb of NH3 = 1.8 x 10^-5) (2 marks)', 'b) pKb = -log(1.8 x 10^-5) = 4.74. For a basic buffer pOH = pKb + log([salt] / [base]) = 4.74 + log(0.20 / 0.30) = 4.74 - 0.18 = 4.57. pH = 14 - 4.57 = 9.43.', null, '[{"point": "pOH = pKb + log([NH4+]/[NH3]) with pKb = 4.74 (1 mark)", "marks": 1}, {"point": "pOH = 4.74 + log(0.20/0.30) = 4.57, so pH = 14 - 4.57 = 9.43 (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns4', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS4b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on buffer solutions.

c) Calculate the pH after 0.010 mol of HCl is added to 1.00 L of this buffer (no volume change). (2 marks)', 'c) The added HCl reacts with the base: NH3 + H+ -> NH4+. NH3 falls to 0.30 - 0.010 = 0.29 mol/L and NH4+ rises to 0.20 + 0.010 = 0.21 mol/L. pOH = 4.74 + log(0.21 / 0.29) = 4.74 - 0.14 = 4.60, so pH = 9.40. The pH changed by only 0.03 unit, showing the buffer action (the same acid in 1 L of pure water would give pH 2).', null, '[{"point": "NH3 + H+ -> NH4+: NH3 = 0.29 mol/L and NH4+ = 0.21 mol/L (1 mark)", "marks": 1}, {"point": "pOH = 4.74 + log(0.21/0.29) = 4.60, pH = 9.40 (change of only 0.03) (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns4', 3, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS4c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS4c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on thermochemistry.

a) State Hess''s law of constant heat summation. (1 mark)', 'a) Hess''s law: the total enthalpy change of a chemical reaction is the same whether it occurs in one step or in several steps, because enthalpy is a state function and depends only on the initial and final states.', null, '[{"point": "The total enthalpy change of a reaction is the same whether it takes place in one step or several steps (it depends only on initial and final states)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns5', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS5a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on thermochemistry.

b) Calculate the enthalpy of formation of ethyne (C2H2) from the enthalpies of combustion: C(graphite) = -393.5, H2(g) = -285.8, C2H2(g) = -1299.6 kJ/mol. (2 marks)', 'b) The formation reaction is 2C(s) + H2(g) -> C2H2(g). Using combustion data: dHf = sum of dHc of reactants - dHc of products = [2(-393.5) + (-285.8)] - (-1299.6) = -1072.8 + 1299.6 = +226.8 kJ/mol. The positive sign shows that ethyne is formed endothermically (it is an energy-rich compound).', null, '[{"point": "2C + H2 -> C2H2; dHf = [2(-393.5) + (-285.8)] - (-1299.6) (1 mark)", "marks": 1}, {"point": "= -1072.8 + 1299.6 = +226.8 kJ/mol (endothermic) (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns5', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS5b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS5b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on thermochemistry.

c) How much heat is released when 5.2 g of ethyne (M = 26 g/mol) is burned completely? (2 marks)', 'c) Moles of ethyne = 5.2 / 26 = 0.20 mol. Heat released = 0.20 x 1299.6 = 259.9 kJ, i.e. about 260 kJ.', null, '[{"point": "moles = 5.2 / 26 = 0.20 mol (1 mark)", "marks": 1}, {"point": "heat = 0.20 x 1299.6 = 259.9 kJ (about 260 kJ) released (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns5', 3, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS5c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS5c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS5c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS5c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on electrolysis.

a) State Faraday''s first law of electrolysis. (1 mark)', 'a) Faraday''s first law: the mass of a substance deposited or liberated at an electrode during electrolysis is directly proportional to the quantity of electricity (charge, Q = It) passed through the electrolyte.', null, '[{"point": "The mass of a substance liberated at an electrode is directly proportional to the quantity of electricity (charge) passed", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns6', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS6a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS6a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on electrolysis.

b) Calculate the mass of copper deposited at the cathode when a current of 2.0 A passes through copper(II) sulphate solution for 30 minutes. (Cu = 63.5; 1 F = 96 485 C/mol) (2 marks)', 'b) Charge Q = I x t = 2.0 A x 1800 s = 3600 C. Moles of electrons = 3600 / 96 485 = 0.0373 mol. Cu2+ + 2e- -> Cu needs 2 mol of electrons per mole of copper, so moles of Cu = 0.0373 / 2 = 0.0187 mol, and mass = 0.01866 x 63.5 = 1.18 g.', null, '[{"point": "Q = It = 2.0 x 1800 = 3600 C, moles of electrons = 3600 / 96 485 = 0.0373 (1 mark)", "marks": 1}, {"point": "Cu2+ + 2e- -> Cu: moles Cu = 0.0373 / 2 = 0.01866; mass = 0.01866 x 63.5 = 1.18 g (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns6', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS6b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS6b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS6b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS6b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on electrolysis.

c) The same charge is used to electrolyse acidified water. Calculate the volume of hydrogen formed at STP. (2 marks)', 'c) At the cathode 2H+ + 2e- -> H2, so 2 mol of electrons give 1 mol of H2: moles of H2 = 0.0373 / 2 = 0.0187 mol. Volume at STP = 0.01866 x 22.4 L = 0.418 L, i.e. about 418 mL.', null, '[{"point": "2H+ + 2e- -> H2: moles H2 = 0.0373 / 2 = 0.01866 mol (1 mark)", "marks": 1}, {"point": "volume = 0.01866 x 22.4 = 0.418 L (418 mL) at STP (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns6', 3, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS6c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS6c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS6c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS6c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on atomic structure.

a) State the Pauli exclusion principle and Hund''s rule of maximum multiplicity. (2 marks)', 'a) Pauli exclusion principle: no two electrons in the same atom can have all four quantum numbers identical; therefore an orbital holds at most two electrons and they must have opposite spins. Hund''s rule: in orbitals of equal energy (a subshell) electrons occupy separate orbitals singly, with parallel spins, before any pairing occurs, because this lowers repulsion and gives the maximum multiplicity.', null, '[{"point": "Pauli: no two electrons in an atom can have the same four quantum numbers, so an orbital holds at most two electrons of opposite spin (1 mark)", "marks": 1}, {"point": "Hund: electrons fill degenerate orbitals singly with parallel spins before pairing (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns7', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS7a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS7a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS7a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS7a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on atomic structure.

b) Write the ground-state electron configurations of chromium (Z = 24) and of the Fe2+ ion (Fe, Z = 26), and explain the exception shown by chromium. (2 marks)', 'b) Chromium: [Ar] 3d5 4s1 (not 3d4 4s2). A half-filled d subshell has extra stability because of its symmetry and high exchange energy, and the 3d and 4s energies are close, so one 4s electron moves into 3d. Fe2+: iron is [Ar] 3d6 4s2; the two 4s electrons are lost first, so Fe2+ is [Ar] 3d6.', null, '[{"point": "Cr: [Ar] 3d5 4s1; Fe2+: [Ar] 3d6 (1 mark)", "marks": 1}, {"point": "Reason: half-filled d subshell (and 4s1) gives extra stability from symmetry and exchange energy, so one 4s electron moves to 3d (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns7', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS7b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS7b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS7b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS7b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on atomic structure.

c) How many orbitals and how many electrons can the shell with n = 3 hold? (1 mark)', 'c) The shell n = 3 has n^2 = 9 orbitals (one 3s, three 3p, five 3d) and can hold 2n^2 = 18 electrons.', null, '[{"point": "n^2 = 9 orbitals; 2n^2 = 18 electrons", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns7', 3, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS7c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS7c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on chemical bonding.

a) Using VSEPR theory, predict the shapes of H2O, BF3 and SF6. (2 marks)', 'a) H2O: four electron pairs around oxygen (two bond pairs, two lone pairs) give a tetrahedral electron arrangement and a bent (V-shaped) molecule with an angle of about 104.5 degrees. BF3: three bond pairs and no lone pair, so a trigonal planar shape with 120 degree angles. SF6: six bond pairs and no lone pair, so a regular octahedral shape with 90 degree angles.', null, '[{"point": "H2O: bent (V-shaped), two bond pairs and two lone pairs (1 mark)", "marks": 1}, {"point": "BF3: trigonal planar (no lone pair); SF6: octahedral (six bond pairs) (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns8', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS8a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS8a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS8a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS8a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on chemical bonding.

b) State the hybridisation of carbon in ethene (C2H4) and in ethyne (C2H2). (1 mark)', 'b) In ethene each carbon forms three sigma bonds and one pi bond and is sp2 hybridised; in ethyne each carbon forms two sigma bonds and two pi bonds and is sp hybridised.', null, '[{"point": "Ethene: sp2; ethyne: sp", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns8', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS8b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS8b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on chemical bonding.

c) Explain why water boils at a much higher temperature than hydrogen sulphide. (2 marks)', 'c) Oxygen is small and very electronegative, so the O-H bonds are strongly polar and water molecules are linked by strong hydrogen bonds; a lot of energy is needed to separate them, giving a boiling point of 100 degrees C. Sulphur is larger and much less electronegative, so H2S cannot form effective hydrogen bonds; only weak dipole-dipole and dispersion forces act, and H2S boils at about -60 degrees C.', null, '[{"point": "Oxygen is small and highly electronegative, so water molecules form strong intermolecular hydrogen bonds (1 mark)", "marks": 1}, {"point": "Sulphur is larger and less electronegative: H2S has only weak dipole-dipole and van der Waals forces, so less energy is needed to separate its molecules (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns8', 3, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS8c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS8c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS8c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS8c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on periodic properties.

a) Define first ionisation energy and explain why it is higher for magnesium than for sodium. (2 marks)', 'a) The first ionisation energy is the minimum energy needed to remove the most loosely held electron from one mole of gaseous atoms to form gaseous 1+ ions. Magnesium (3s2) has 12 protons and sodium (3s1) has 11; both lose electrons from the third shell, but the greater nuclear charge in Mg pulls the electrons closer (smaller radius), so more energy is needed.', null, '[{"point": "First ionisation energy = energy needed to remove the most loosely held electron from one mole of gaseous atoms (1 mark)", "marks": 1}, {"point": "Mg has a greater nuclear charge, same shell (3s) and a smaller radius, so its outer electron is held more strongly (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns9', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS9a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS9a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS9a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS9a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on periodic properties.

b) Explain why the first ionisation energy of nitrogen is higher than that of oxygen. (2 marks)', 'b) Nitrogen (1s2 2s2 2p3) has a half-filled p subshell with three unpaired electrons, which is especially stable. Oxygen (2p4) has one p orbital holding a pair of electrons; repulsion between the paired electrons makes one of them easier to remove, so oxygen''s ionisation energy is lower than nitrogen''s even though its nuclear charge is higher.', null, '[{"point": "N has the half-filled stable 2p3 configuration with all p electrons unpaired (1 mark)", "marks": 1}, {"point": "In O (2p4) one p orbital has a pair; the electron-electron repulsion makes that electron easier to remove (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns9', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS9b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS9b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS9b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS9b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on periodic properties.

c) How does the atomic radius change across a period from left to right? (1 mark)', 'c) Atomic radius decreases from left to right across a period, because the nuclear charge increases by one each step while the added electron enters the same shell and shielding changes little, so the electrons are pulled closer.', null, '[{"point": "The radius decreases because nuclear charge increases while electrons are added to the same shell", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns9', 3, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS9c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS9c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on coordination compounds.

a) Name the complexes [Co(NH3)6]Cl3 and K4[Fe(CN)6]. (2 marks)', 'a) [Co(NH3)6]Cl3: six neutral ammine ligands, cobalt oxidation state +3 (to balance three chlorides), so hexaamminecobalt(III) chloride. K4[Fe(CN)6]: the complex ion carries 4- charge, six CN- gives iron +2, and the anion ending is -ate, so potassium hexacyanoferrate(II).', null, '[{"point": "[Co(NH3)6]Cl3 is hexaamminecobalt(III) chloride (1 mark)", "marks": 1}, {"point": "K4[Fe(CN)6] is potassium hexacyanoferrate(II) (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns10', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS10a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS10a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS10a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS10a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on coordination compounds.

b) Define the terms ligand and coordination number, with an example. (1 mark)', 'b) A ligand is an ion or molecule with a lone pair that it donates to the central metal ion to form a coordinate bond (e.g. NH3, H2O, Cl-, CN-). The coordination number is the number of donor atoms attached to the central metal; in [Co(NH3)6]3+ it is 6.', null, '[{"point": "Ligand: ion or molecule that donates a lone pair to the central metal; coordination number: number of donor atoms bonded to the metal, e.g. 6 in [Co(NH3)6]3+", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns10', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS10b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS10b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on coordination compounds.

c) Explain, using crystal field theory, why many transition metal complexes are coloured. (2 marks)', 'c) In crystal field theory the ligands approach the metal ion and split the five d orbitals into groups of different energy (in an octahedral complex, a lower t2g set and a higher eg set). The energy gap often corresponds to visible light, so a d electron can absorb a photon of that colour and jump to the higher set (d-d transition). The light that is not absorbed, the complementary colour, is seen. Ions with no d electrons or with full d10 subshells (such as Zn2+) are colourless.', null, '[{"point": "Ligands split the five d orbitals into two sets of different energy (t2g and eg in an octahedral field) (1 mark)", "marks": 1}, {"point": "A d electron absorbs visible light of energy equal to the gap and jumps to the higher set; the complementary colour is seen (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns10', 3, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS10c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS10c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS10c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS10c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on organic reaction mechanisms.

a) State Markovnikov''s rule and give the major product of the addition of HBr to propene. (2 marks)', 'a) Markovnikov''s rule: when HX adds to an unsymmetrical alkene, the hydrogen atom attaches to the carbon of the double bond that already carries more hydrogen atoms, and X attaches to the other carbon; this follows the formation of the more stable carbocation. Propene + HBr gives mainly 2-bromopropane, CH3-CHBr-CH3.', null, '[{"point": "In the addition of HX to an unsymmetrical alkene the hydrogen adds to the carbon that already has more hydrogens (the more stable carbocation forms) (1 mark)", "marks": 1}, {"point": "Propene + HBr gives 2-bromopropane (CH3CHBrCH3) as the major product (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns11', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS11a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS11a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS11a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS11a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on organic reaction mechanisms.

b) State two differences between SN1 and SN2 reactions. (2 marks)', 'b) SN1 is a two-step reaction through a carbocation intermediate; the rate depends only on the substrate (first order); it gives racemisation and is favoured by tertiary halides and polar protic solvents. SN2 is a one-step reaction in which the nucleophile attacks from the back as the leaving group departs; the rate depends on both substrate and nucleophile (second order); it gives inversion of configuration and is favoured by primary halides and unhindered substrates.', null, '[{"point": "SN1: two steps through a carbocation, rate depends on substrate only (first order), racemisation, favoured by tertiary halides and polar protic solvents (1 mark)", "marks": 1}, {"point": "SN2: one step with backside attack, rate depends on substrate and nucleophile (second order), inversion of configuration, favoured by primary halides (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns11', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS11b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS11b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS11b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS11b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on organic reaction mechanisms.

c) What is observed when ethene is passed into bromine water? (1 mark)', 'c) The orange-brown colour of bromine water disappears (it is decolourised) because bromine adds across the C=C double bond, giving 1,2-dibromoethane (together with some bromoethanol). This is a test for unsaturation.', null, '[{"point": "The orange-brown bromine water is decolourised (addition across the C=C bond gives 1,2-dibromoethane / bromohydrin)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns11', 3, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS11c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS11c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on aldehydes, ketones and alcohols.

a) Describe the Tollens'' test and the Fehling''s test and state which compounds give a positive result. (2 marks)', 'a) Tollens'' test: the sample is warmed with ammoniacal silver nitrate [Ag(NH3)2]+; an aldehyde is oxidised to a carboxylate and silver ions are reduced to metallic silver, giving a silver mirror. Fehling''s test: the sample is heated with alkaline copper(II) tartrate; aliphatic aldehydes reduce the blue Cu2+ to a red-brown precipitate of Cu2O. Ketones do not give either test, so they distinguish aldehydes from ketones.', null, '[{"point": "Tollens'' (ammoniacal silver nitrate): silver mirror with aldehydes; Fehling''s (alkaline copper(II) tartrate): red-brown Cu2O precipitate with aliphatic aldehydes (1 mark)", "marks": 1}, {"point": "Ketones (and aromatic aldehydes for Fehling''s) do not react, so the tests separate aldehydes from ketones (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns12', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS12a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS12a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS12a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS12a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on aldehydes, ketones and alcohols.

b) Which of methanol, ethanol and propan-2-ol give a positive iodoform test? Give a reason. (2 marks)', 'b) Ethanol and propan-2-ol give a yellow precipitate of iodoform (CHI3) with iodine and sodium hydroxide, because they contain the CH3-CH(OH)- unit, which is oxidised to a CH3-C(=O)- group that is then iodinated and cleaved. Methanol has no such group and gives no precipitate.', null, '[{"point": "Ethanol and propan-2-ol give a yellow precipitate of iodoform (1 mark)", "marks": 1}, {"point": "They contain the CH3-CH(OH)- group (or CH3CO- after oxidation); methanol does not (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns12', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS12b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS12b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS12b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS12b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on aldehydes, ketones and alcohols.

c) What is formed when propanone is reduced with sodium borohydride? (1 mark)', 'c) Sodium borohydride reduces the carbonyl group of propanone (acetone) to the secondary alcohol propan-2-ol, CH3CH(OH)CH3.', null, '[{"point": "Propan-2-ol (secondary alcohol)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns12', 3, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS12c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS12c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on polymers.

a) Distinguish between addition and condensation polymerisation, with one example of each. (2 marks)', 'a) In addition polymerisation unsaturated monomers (containing C=C) add to one another without losing any atom, so the polymer has the same empirical formula as the monomer, e.g. ethene to polyethene. In condensation polymerisation the monomers carry two functional groups and join with the loss of a small molecule (usually water or HCl), e.g. hexane-1,6-diamine and hexanedioic acid forming nylon-6,6, or ethane-1,2-diol and terephthalic acid forming PET.', null, '[{"point": "Addition: monomers with C=C join with no loss of atoms, e.g. ethene to polyethene (1 mark)", "marks": 1}, {"point": "Condensation: monomers with two functional groups join with loss of a small molecule such as water, e.g. nylon-6,6 or polyester (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns13', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS13a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS13a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS13a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS13a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on polymers.

b) Name the monomers of nylon-6,6 and of poly(vinyl chloride) (PVC). (2 marks)', 'b) Nylon-6,6 is made from hexane-1,6-diamine, H2N(CH2)6NH2, and hexanedioic (adipic) acid, HOOC(CH2)4COOH, joined by amide links. PVC is made by addition polymerisation of chloroethene (vinyl chloride), CH2=CHCl.', null, '[{"point": "Nylon-6,6: hexane-1,6-diamine (hexamethylenediamine) and hexanedioic (adipic) acid (1 mark)", "marks": 1}, {"point": "PVC: chloroethene (vinyl chloride) (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns13', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS13b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS13b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS13b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS13b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on polymers.

c) What is a biodegradable polymer? Give one example. (1 mark)', 'c) A biodegradable polymer can be broken down by bacteria or fungi into water, carbon dioxide and biomass. Examples are polylactic acid (PLA) and polyhydroxybutyrate (PHB), which contain ester links that enzymes can hydrolyse.', null, '[{"point": "A polymer that micro-organisms can break down into harmless products, e.g. polylactic acid (PLA) or polyhydroxybutyrate (PHB)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns13', 3, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS13c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS13c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on soaps and detergents.

a) Write the general equation for saponification of a fat by sodium hydroxide. (2 marks)', 'a) Saponification is alkaline hydrolysis of a fat or oil (a triglyceride): (RCOO)3C3H5 + 3NaOH -> C3H5(OH)3 + 3RCOONa. The products are glycerol and the sodium salt of the fatty acids, which is soap.', null, '[{"point": "Fat (triglyceride) + 3NaOH -> glycerol + 3 RCOONa (soap) (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns14', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS14a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS14a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS14a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS14a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on soaps and detergents.

b) Explain why synthetic detergents work in hard water but soap does not. (2 marks)', 'b) In hard water, soap (e.g. sodium stearate) reacts with Ca2+ and Mg2+ to give insoluble calcium and magnesium stearates (scum), so no lather forms until all the hardness ions are removed. Synthetic detergents such as sodium alkylbenzene sulphonates have calcium and magnesium salts that are soluble, so they keep their cleaning action and lather in hard water.', null, '[{"point": "Soap forms insoluble calcium and magnesium salts (scum) with hardness ions, wasting soap (1 mark)", "marks": 1}, {"point": "Detergents (sulphonates / alkyl sulphates) form soluble calcium and magnesium salts, so lather and cleaning continue (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns14', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS14b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS14b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS14b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS14b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on soaps and detergents.

c) What is a micelle? (1 mark)', 'c) A micelle is a spherical aggregate formed when soap or detergent ions gather in water above a certain concentration, with the hydrophobic hydrocarbon tails pointing inwards (holding grease) and the ionic heads facing the water; this lets oil and dirt be dispersed and rinsed away.', null, '[{"point": "A spherical cluster of soap or detergent ions in water, hydrophobic tails inside and ionic heads outside, that traps grease", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns14', 3, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS14c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS14c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on atomic absorption spectroscopy (AAS).

a) State the principle of AAS and name the main parts of the instrument. (2 marks)', 'a) In atomic absorption spectroscopy the sample is converted to free atoms in a flame or a graphite furnace. Ground-state atoms absorb radiation at the specific wavelength that excites their electrons, and by the Beer-Lambert law the absorbance is proportional to the concentration of the element. The main parts are the hollow cathode lamp, the atomiser (burner or furnace), a monochromator to isolate the line, a detector (photomultiplier) and a readout.', null, '[{"point": "Free ground-state atoms in a flame or furnace absorb light of their characteristic wavelength; absorbance is proportional to concentration (1 mark)", "marks": 1}, {"point": "Parts: hollow cathode lamp, atomiser (flame/ graphite furnace), monochromator, detector and readout (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns15', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS15a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS15a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS15a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS15a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on atomic absorption spectroscopy (AAS).

b) Why is a hollow cathode lamp of the same metal used as the source? (1 mark)', 'b) The hollow cathode lamp has a cathode made of the element being determined, so it emits narrow lines at exactly the wavelengths that the free atoms of that element absorb. This makes the method highly selective, so one element can be measured in the presence of others, and gives a linear calibration.', null, '[{"point": "It emits very sharp lines at exactly the wavelengths the atoms of that element absorb, giving selectivity and good linearity", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns15', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS15b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS15b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on atomic absorption spectroscopy (AAS).

c) State two differences between atomic absorption and flame emission spectrometry. (2 marks)', 'c) In AAS the light absorbed by ground-state atoms is measured and a lamp is needed; in flame emission the light emitted by atoms excited in the flame is measured and no lamp is used. AAS is much less sensitive to flame temperature and is suitable for most metals, while flame emission works best for elements easily excited at flame temperatures, such as sodium, potassium, lithium and calcium.', null, '[{"point": "AAS measures light absorbed by ground-state atoms and needs a lamp; flame emission measures light emitted by thermally excited atoms and needs no lamp (1 mark)", "marks": 1}, {"point": "AAS is not very temperature-sensitive and suits most metals; flame emission is limited to easily excited elements such as Na, K, Li, Ca (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns15', 3, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS15c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS15c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS15c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS15c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the disinfection of drinking water.

a) Write the reaction of chlorine with water and name the species that kills microbes. (1 mark)', 'a) Cl2 + H2O <-> HOCl + H+ + Cl-. Hypochlorous acid (HOCl) is the main disinfecting species; it passes through cell walls and damages the cell''s enzymes. At high pH it ionises to the much weaker hypochlorite ion OCl-.', null, '[{"point": "Cl2 + H2O <-> HOCl + HCl; hypochlorous acid (HOCl) is the main disinfecting species", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: WHO Guidelines for drinking-water quality, disinfection: free chlorine residual at least 0.5 mg/L after at least 30 min contact at pH below 8; turbidity ideally below 1 NTU https://www.who.int/publications/i/item/9789240121225 (search summary only; also WEDC chlorination factsheet https://lboro.ac.uk/research/wedc/well/water-supply/ws-factsheets/chlorination)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns16', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS16a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS16a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the disinfection of drinking water.

b) State the WHO guidance for the free chlorine residual, the contact time and the pH needed for effective disinfection. (2 marks)', 'b) WHO guidance for effective disinfection is a free chlorine residual of at least 0.5 mg/L after a contact time of at least 30 minutes, at a pH below 8.0, in water of low turbidity. At pH above 8 less HOCl is present, so the dose or contact time must be increased.', null, '[{"point": "Free chlorine residual of at least 0.5 mg/L (1 mark)", "marks": 1}, {"point": "after a contact time of at least 30 minutes at pH below 8 (HOCl falls off at high pH) (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: WHO Guidelines for drinking-water quality, disinfection: free chlorine residual at least 0.5 mg/L after at least 30 min contact at pH below 8; turbidity ideally below 1 NTU https://www.who.int/publications/i/item/9789240121225 (search summary only; also WEDC chlorination factsheet https://lboro.ac.uk/research/wedc/well/water-supply/ws-factsheets/chlorination)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns16', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS16b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS16b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS16b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS16b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the disinfection of drinking water.

c) Why must the turbidity of water be low before chlorination? (2 marks)', 'c) Suspended particles can surround and protect micro-organisms so that chlorine cannot reach them; organic matter in the particles also uses up chlorine (chlorine demand) and may produce harmful by-products such as trihalomethanes. WHO therefore advises that turbidity should be below 5 NTU and ideally below 1 NTU before chlorination; coagulation, sedimentation and filtration are used to achieve this.', null, '[{"point": "Suspended particles shield microbes from chlorine and so reduce disinfection (1 mark)", "marks": 1}, {"point": "They also exert chlorine demand (react with chlorine) and form disinfection by-products; WHO suggests turbidity ideally below 1 NTU (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: WHO Guidelines for drinking-water quality, disinfection: free chlorine residual at least 0.5 mg/L after at least 30 min contact at pH below 8; turbidity ideally below 1 NTU https://www.who.int/publications/i/item/9789240121225 (search summary only; also WEDC chlorination factsheet https://lboro.ac.uk/research/wedc/well/water-supply/ws-factsheets/chlorination)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns16', 3, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS16c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS16c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS16c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS16c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on corrosion.

a) Explain the electrochemical theory of the rusting of iron, with the anode and cathode reactions. (2 marks)', 'a) Rusting occurs where iron is in contact with water and oxygen, which form tiny electrochemical cells on the surface. At the anode (a small region) iron is oxidised: Fe -> Fe2+ + 2e-. The electrons flow through the metal to the cathode region, where oxygen dissolved in the water is reduced: O2 + 2H2O + 4e- -> 4OH-. The Fe2+ and OH- ions react and are further oxidised by oxygen to hydrated iron(III) oxide, Fe2O3.xH2O, which is rust. Dissolved salts and acids speed up the process by increasing conductivity.', null, '[{"point": "Anode: Fe -> Fe2+ + 2e- (a small area of the iron surface) (1 mark)", "marks": 1}, {"point": "Cathode: O2 + 2H2O + 4e- -> 4OH- (elsewhere on the wet surface); Fe2+ and OH- go on to form hydrated iron(III) oxide, rust (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns17', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS17a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS17a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS17a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS17a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on corrosion.

b) State two methods of preventing the corrosion of iron. (2 marks)', 'b) Barrier methods: coating the surface with paint, grease or oil, or with a metal such as zinc (galvanising), tin or chromium. Electrochemical methods: attaching a more reactive metal as a sacrificial anode, impressed current cathodic protection, or alloying iron with chromium and nickel to make stainless steel.', null, '[{"point": "Barrier methods: painting, oiling, galvanising (zinc coating), plating (1 mark)", "marks": 1}, {"point": "Electrochemical: sacrificial anodes, alloying (stainless steel), cathodic protection (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns17', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS17b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS17b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS17b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS17b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on corrosion.

c) Why does a magnesium block attached to a buried steel pipe protect it? (1 mark)', 'c) Magnesium lies above iron in the reactivity series and is oxidised in preference (Mg -> Mg2+ + 2e-); the electrons keep the steel as the cathode where it cannot dissolve. The magnesium is sacrificed and must be replaced from time to time.', null, '[{"point": "Magnesium is more reactive than iron, so it corrodes in preference (sacrificial anode) and the steel becomes the cathode", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns17', 3, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS17c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS17c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the treatment of analytical data.
Four titres of a standard HCl solution used to titrate 25.00 mL of 0.1000 M NaOH were 24.30, 24.40, 24.35 and 24.25 mL.

a) Calculate the mean titre and the standard deviation. (2 marks)', 'a) Mean = (24.30 + 24.40 + 24.35 + 24.25) / 4 = 24.325 mL. Deviations: -0.025, +0.075, +0.025, -0.075; squares sum to 0.0125, divided by (n - 1) = 3 gives 0.004167; standard deviation s = 0.0645 mL (about 0.065 mL).', null, '[{"point": "mean = 24.325 mL (about 24.33 mL) (1 mark)", "marks": 1}, {"point": "s = sqrt(sum of squared deviations / (n - 1)) = 0.065 mL (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns18', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS18a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS18a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS18a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS18a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the treatment of analytical data.
Four titres of a standard HCl solution used to titrate 25.00 mL of 0.1000 M NaOH were 24.30, 24.40, 24.35 and 24.25 mL.

b) Calculate the molarity of the HCl and the relative standard deviation (RSD, %) of the titres. (2 marks)', 'b) For 1 : 1 neutralisation, M(HCl) x 24.325 = 0.1000 x 25.00, so M(HCl) = 2.500 / 24.325 = 0.1028 M. RSD = (s / mean) x 100 = (0.0645 / 24.325) x 100 = 0.27%, showing good precision.', null, '[{"point": "M(HCl) = 25.00 x 0.1000 / 24.325 = 0.1028 M (1 mark)", "marks": 1}, {"point": "RSD = 0.0645 / 24.325 x 100 = 0.27% (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns18', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS18b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS18b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS18b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS18b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the treatment of analytical data.
Four titres of a standard HCl solution used to titrate 25.00 mL of 0.1000 M NaOH were 24.30, 24.40, 24.35 and 24.25 mL.

c) State one way of reducing random error in such measurements. (1 mark)', 'c) Random error is reduced by increasing the number of replicate titrations and averaging them, by using finer, calibrated glassware, or by choosing a sample size that gives a larger titre so the reading error is a smaller fraction of the result.', null, '[{"point": "Repeat the measurement and average (more replicates), use better calibrated apparatus, or a larger titre", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns18', 3, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS18c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS18c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on industrial chemistry.

a) State the conditions used in the Haber process and explain why a compromise temperature is chosen. (2 marks)', 'a) The Haber process N2 + 3H2 <-> 2NH3 (exothermic) uses about 400-450 degrees C, 150-250 atm pressure and a finely divided iron catalyst with promoters. A low temperature would favour the yield of ammonia but the reaction would be far too slow; a high temperature would be fast but would reduce the yield. A compromise temperature gives an acceptable rate with a reasonable yield, and unreacted gases are recycled.', null, '[{"point": "About 400-450 degrees C, 150-250 atm, iron catalyst (1 mark)", "marks": 1}, {"point": "The reaction is exothermic: low temperature gives a higher yield but is too slow, so a compromise gives an acceptable rate and yield (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns19', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS19a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS19a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS19a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS19a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on industrial chemistry.

b) Write the three main steps of the Contact process for sulphuric acid. (2 marks)', 'b) Step 1: sulphur is burned (or metal sulphide ores roasted) to give sulphur dioxide, S + O2 -> SO2. Step 2: SO2 is oxidised to SO3 by air over a vanadium(V) oxide catalyst at about 450 degrees C, 2SO2 + O2 <-> 2SO3. Step 3: SO3 is absorbed in concentrated sulphuric acid to give oleum, H2S2O7, which is diluted with water to give H2SO4 of the required concentration (SO3 is not absorbed directly in water because it forms a fine acid mist).', null, '[{"point": "Burn sulphur (or roast pyrites) to SO2; oxidise SO2 to SO3 over V2O5 catalyst at about 450 degrees C (1 mark)", "marks": 1}, {"point": "Absorb SO3 in concentrated H2SO4 to make oleum, then dilute with water (not directly in water, which gives a mist) (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns19', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS19b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS19b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS19b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS19b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on industrial chemistry.

c) Why is a little gypsum added to cement clinker? (1 mark)', 'c) A small amount of gypsum (about 3-5%) is ground with the clinker to slow the very fast reaction of tricalcium aluminate with water, so that the cement sets in a workable time rather than by flash setting.', null, '[{"point": "Gypsum controls the setting time by slowing the hydration of tricalcium aluminate; without it cement sets too quickly (flash set)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns19', 3, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS19c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS19c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on colligative properties.

a) What is a colligative property? Name two. (1 mark)', 'a) Colligative properties depend only on the number of solute particles in a given amount of solvent and not on their identity. Examples: relative lowering of vapour pressure, elevation of boiling point, depression of freezing point and osmotic pressure.', null, '[{"point": "A property that depends on the number of solute particles and not on their nature, e.g. lowering of vapour pressure, boiling-point elevation, freezing-point depression, osmotic pressure", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns20', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS20a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS20a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on colligative properties.

b) Calculate the osmotic pressure of a 0.10 mol/L glucose solution at 27 °C. (R = 0.08206 L atm mol-1 K-1) (2 marks)', 'b) Osmotic pressure pi = CRT = 0.10 mol/L x 0.08206 L atm mol-1 K-1 x 300 K = 2.46 atm.', null, '[{"point": "pi = CRT with T = 300 K (1 mark)", "marks": 1}, {"point": "pi = 0.10 x 0.08206 x 300 = 2.46 atm (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns20', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS20b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS20b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS20b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS20b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on colligative properties.

c) Calculate the boiling point elevation when 18 g of glucose (M = 180 g/mol) is dissolved in 500 g of water. (Kb of water = 0.512 K kg/mol) (2 marks)', 'c) Moles of glucose = 18 / 180 = 0.10 mol; molality m = 0.10 / 0.500 kg = 0.20 mol/kg. Boiling-point elevation dTb = Kb x m = 0.512 x 0.20 = 0.10 K, so the solution boils at about 100.10 degrees C.', null, '[{"point": "molality = (18/180) / 0.500 = 0.20 mol/kg (1 mark)", "marks": 1}, {"point": "dTb = Kb x m = 0.512 x 0.20 = 0.10 K (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns20', 3, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS20c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS20c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS20c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS20c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on environmental chemistry.

a) Explain how acid rain forms, with equations for sulphur. (2 marks)', 'a) Burning coal, oil and other fuels containing sulphur releases sulphur dioxide: S + O2 -> SO2. In the air it is slowly oxidised to sulphur trioxide (2SO2 + O2 -> 2SO3, helped by catalysts and particles), which dissolves in water droplets: SO3 + H2O -> H2SO4. Nitrogen oxides similarly form nitric acid. Rain with a pH below about 5.6 is called acid rain; it damages forests, lakes, soils, buildings and metal structures.', null, '[{"point": "Burning of sulphur-containing fuels gives SO2 (S + O2 -> SO2); it is oxidised in air to SO3 (1 mark)", "marks": 1}, {"point": "SO3 + H2O -> H2SO4 falls as acid rain, with nitric acid from nitrogen oxides, pH below 5.6 (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns21', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS21a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS21a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS21a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS21a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on environmental chemistry.

b) Name two greenhouse gases and explain the greenhouse effect. (2 marks)', 'b) Greenhouse gases include carbon dioxide, methane, nitrous oxide, water vapour and CFCs. Sunlight warms the earth, which re-emits the energy as infrared radiation; greenhouse gases absorb part of this radiation and radiate some back to the surface, keeping the lower atmosphere warmer than it would otherwise be. Rising concentrations from human activity enhance this effect and cause global warming.', null, '[{"point": "Examples: CO2, CH4, N2O, water vapour, CFCs (any two) (1 mark)", "marks": 1}, {"point": "They absorb infrared radiation re-emitted by the earth and send part back, warming the lower atmosphere (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns21', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS21b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS21b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS21b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS21b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on environmental chemistry.

c) Name the chemicals mainly responsible for ozone depletion. (1 mark)', 'c) Chlorofluorocarbons (CFCs), together with halons and other chlorine- and bromine-containing compounds; UV light in the stratosphere frees chlorine atoms, which destroy ozone in catalytic cycles.', null, '[{"point": "Chlorofluorocarbons (CFCs), halons and other chlorine / bromine compounds", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-ns21', 3, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NS21c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS21c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Corrosion of roofing sheets
A school in a high-rainfall district uses galvanised iron (zinc-coated steel) sheets on its roof and steel pipes buried in the ground for its water supply. After a few years the roof sheets near the edges show reddish-brown patches, and a buried pipe near the kitchen drain has leaked at a joint where a brass fitting was fixed to the steel pipe. The school''s science teacher wants to understand why this happened and how to prevent it.

1. Explain, with half-reactions, the electrochemical process by which iron rusts in moist air. Why do salts and acidic water make rusting faster? (10 marks)', 'Rusting is electrochemical. A film of water on the iron acts as an electrolyte and different parts of the surface act as anodes and cathodes. At the anode iron is oxidised: Fe -> Fe2+ + 2e-. The electrons move through the metal to the cathode, where dissolved oxygen is reduced: O2 + 2H2O + 4e- -> 4OH-. Fe2+ and OH- form Fe(OH)2, which air oxidises to hydrated iron(III) oxide, Fe2O3.xH2O (rust). Rust is porous and flaky, so it does not protect the metal below and corrosion continues. Salts (e.g. sea spray or road salt) dissolve in the water film and greatly increase its conductivity, so the current in the cell is larger and rusting is faster. Acidic water adds H+ ions, which can be reduced at the cathode (2H+ + 2e- -> H2) as well as oxygen, and also dissolves protective oxide films, so corrosion is faster.', null, '[{"point": "Anodic reaction Fe -> Fe2+ + 2e-; cathodic reaction O2 + 2H2O + 4e- -> 4OH-; electron flow through the metal and ion flow through the water film (a small cell)", "marks": 4}, {"point": "Further oxidation of Fe(OH)2 to hydrated iron(III) oxide (rust), which is porous and does not protect", "marks": 2}, {"point": "Salts raise the conductivity of the water film; acid supplies H+ (extra cathode reaction) and removes oxide; both speed up the cell", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case1', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC1Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Corrosion of roofing sheets
A school in a high-rainfall district uses galvanised iron (zinc-coated steel) sheets on its roof and steel pipes buried in the ground for its water supply. After a few years the roof sheets near the edges show reddish-brown patches, and a buried pipe near the kitchen drain has leaked at a joint where a brass fitting was fixed to the steel pipe. The school''s science teacher wants to understand why this happened and how to prevent it.

2. Why does the zinc coating protect the roof sheets even where it is scratched, while a tin coating would not? Why are the sheets nevertheless rusting at the edges after some years? (10 marks)', 'Zinc is higher in the reactivity series than iron (standard electrode potential of Zn2+/Zn is -0.76 V against -0.44 V for Fe2+/Fe). When the coating is scratched and water reaches both metals, zinc forms the anode and is oxidised in preference (Zn -> Zn2+ + 2e-), while the exposed iron acts as the cathode and does not corrode; this is called sacrificial or galvanic protection. Tin is less reactive than iron (about -0.14 V), so in a scratched tin plate the iron becomes the anode and corrodes even faster than uncoated iron, so tin protects only as long as the coating is perfect (a barrier only). On the roof the zinc is slowly consumed, particularly at cut edges, nail holes and where rain is acidic, and as the thin zinc layer is used up the iron is exposed and begins to rust, appearing first at the edges.', null, '[{"point": "Zinc is more reactive than iron (E0 Zn2+/Zn = -0.76 V, Fe2+/Fe = -0.44 V), so zinc acts as the anode and is oxidised; iron becomes the cathode and is protected even when the coating is broken (sacrificial protection)", "marks": 4}, {"point": "Tin is less reactive than iron (E0 about -0.14 V): once scratched the iron becomes the anode and corrodes faster than if uncoated", "marks": 3}, {"point": "Zinc slowly dissolves and is used up (thin coating at cut edges, acid rain), so after some years the iron is exposed", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case1', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC1Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Corrosion of roofing sheets
A school in a high-rainfall district uses galvanised iron (zinc-coated steel) sheets on its roof and steel pipes buried in the ground for its water supply. After a few years the roof sheets near the edges show reddish-brown patches, and a buried pipe near the kitchen drain has leaked at a joint where a brass fitting was fixed to the steel pipe. The school''s science teacher wants to understand why this happened and how to prevent it.

3. A brass fitting is joined directly to a steel pipe in damp soil. Explain why the steel corrodes near the joint, and state how this can be prevented. (10 marks)', 'Brass is an alloy of copper and zinc and behaves as a more noble metal than steel in soil. Where the two metals touch in wet soil (the electrolyte) they form a galvanic cell: the more reactive steel becomes the anode and dissolves (Fe -> Fe2+ + 2e-), while oxygen is reduced at the brass cathode. Because the small steel area near the joint supplies the current for the large cathode, the attack is concentrated and a leak develops at the joint. Prevention: electrically isolate the two metals with insulating gaskets, sleeves or unions; use pipe and fitting of the same or a compatible metal; coat and wrap the joint so water cannot reach it; or attach a sacrificial magnesium or zinc anode (or use impressed-current cathodic protection) so the steel is kept cathodic.', null, '[{"point": "Two dissimilar metals in contact in an electrolyte form a galvanic cell; steel (iron) is more reactive than brass (copper-zinc alloy, copper being noble) so steel is the anode and corrodes, brass is the cathode", "marks": 5}, {"point": "Prevention: insulate the metals with a non-conducting gasket or sleeve, use a fitting of the same metal, coat the joint, or use a sacrificial anode / cathodic protection", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case1', 3, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC1Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Corrosion of roofing sheets
A school in a high-rainfall district uses galvanised iron (zinc-coated steel) sheets on its roof and steel pipes buried in the ground for its water supply. After a few years the roof sheets near the edges show reddish-brown patches, and a buried pipe near the kitchen drain has leaked at a joint where a brass fitting was fixed to the steel pipe. The school''s science teacher wants to understand why this happened and how to prevent it.

4. A magnesium anode is attached to a buried steel pipe and delivers an average protection current of 0.20 A. Calculate the mass of magnesium consumed in one year (365 days). (Mg = 24.3; 1 F = 96 485 C/mol) (10 marks)', 'Time = 365 x 24 x 3600 = 3.1536 x 10^7 s. Charge Q = I t = 0.20 A x 3.1536 x 10^7 s = 6.307 x 10^6 C. Moles of electrons = 6.307 x 10^6 / 96 485 = 65.37 mol. The anode reaction Mg -> Mg2+ + 2e- gives 2 mol of electrons per mole of magnesium, so moles of Mg = 65.37 / 2 = 32.68 mol. Mass = 32.68 x 24.3 = 794 g, i.e. about 0.79 kg of magnesium per year. Anodes are therefore made large enough (usually with an allowance for losses, since some current is wasted by self-corrosion of magnesium) to last for the design life of the pipe and are replaced when consumed.', null, '[{"point": "Charge Q = I x t = 0.20 x 365 x 24 x 3600 = 6.31 x 10^6 C", "marks": 3}, {"point": "Moles of electrons = 6.307 x 10^6 / 96 485 = 65.4 mol; Mg -> Mg2+ + 2e- so moles Mg = 32.7", "marks": 4}, {"point": "Mass = 32.7 x 24.3 = 794 g (about 0.79 kg); comment: the anode must be replaced when used up / sized for the design life", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case1', 4, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC1Q4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1: Corrosion of roofing sheets
A school in a high-rainfall district uses galvanised iron (zinc-coated steel) sheets on its roof and steel pipes buried in the ground for its water supply. After a few years the roof sheets near the edges show reddish-brown patches, and a buried pipe near the kitchen drain has leaked at a joint where a brass fitting was fixed to the steel pipe. The school''s science teacher wants to understand why this happened and how to prevent it.

5. List four methods that the school could use to protect its roof sheets and pipes from corrosion, and explain why stainless steel resists rusting. (10 marks)', 'Methods: (1) Painting or coating the roof sheets, which forms a barrier to water and oxygen; the paint must be renewed when damaged. (2) Keeping the zinc coating intact: avoid cutting edges without sealing, and use proper sealed fixings. (3) Cathodic protection of buried steel pipes with sacrificial magnesium or zinc anodes. (4) Electrical isolation of dissimilar metals with insulating gaskets, or replacing the buried steel pipe with plastic (PVC or HDPE) pipe that does not rust. Good drainage and keeping surfaces dry also help. Stainless steel contains at least about 10.5% chromium (often with nickel). Chromium reacts with oxygen to form a very thin, tightly adhering and transparent film of chromium(III) oxide, Cr2O3, which prevents oxygen and water from reaching the iron and which re-forms quickly if scratched (self-healing); this passive layer makes stainless steel resist rusting.', null, '[{"point": "Four methods with the principle: painting/ coating (barrier), regular maintenance of galvanised layer, sacrificial anode / cathodic protection for buried pipes, insulating dissimilar metals, using plastic (HDPE/PVC) pipes, good drainage (keep dry)", "marks": 6}, {"point": "Stainless steel: alloyed with at least about 10.5% chromium; chromium forms a thin, tight, self-healing Cr2O3 layer that blocks oxygen and water; nickel improves toughness and corrosion resistance", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case1', 5, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC1Q5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Analysis of a nitrogen fertiliser
A farmers'' cooperative sells a bag of fertiliser labelled as "urea". A laboratory chemist checks the nitrogen content by the Kjeldahl method. A 1.00 g sample is digested with concentrated sulphuric acid and a catalyst, which converts all nitrogen to ammonium sulphate. The mixture is made alkaline with sodium hydroxide and the ammonia is distilled into 50.0 mL of 0.500 M hydrochloric acid. The excess hydrochloric acid needs 40.0 mL of 0.2500 M sodium hydroxide to titrate. (N = 14.01, H = 1.008, C = 12.01, O = 16.00, S = 32.06)

1. Why do crops need nitrogen, phosphorus and potassium? Write what the numbers N-P-K on a fertiliser bag represent. (10 marks)', 'Plants take up nitrogen as nitrate and ammonium; it is part of amino acids, proteins, chlorophyll and nucleic acids and so drives leafy growth and yield. Phosphorus (taken as phosphate) is part of ATP, nucleic acids and phospholipids and is important for root development, flowering and seed formation. Potassium is needed to activate many enzymes, regulate stomata and water balance, and improve resistance to disease and drought. These three are needed in the largest amounts and are most often deficient in soils, so they are the primary nutrients in fertilisers. The three numbers N-P-K on a fertiliser bag give the percentage by mass of nitrogen (as N), phosphorus (expressed as P2O5) and potassium (expressed as K2O) in the product; for example 20-10-10 contains 20% N, 10% P2O5 and 10% K2O.', null, '[{"point": "Nitrogen: component of amino acids, proteins, chlorophyll and nucleic acids; leafy growth. Phosphorus: ATP, nucleic acids, root and seed development. Potassium: enzyme activation, water balance, disease resistance", "marks": 6}, {"point": "N-P-K ratings: percentage by mass of N, P2O5 and K2O (the conventional way of stating the content), e.g. 20-10-10", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case2', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC2Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Analysis of a nitrogen fertiliser
A farmers'' cooperative sells a bag of fertiliser labelled as "urea". A laboratory chemist checks the nitrogen content by the Kjeldahl method. A 1.00 g sample is digested with concentrated sulphuric acid and a catalyst, which converts all nitrogen to ammonium sulphate. The mixture is made alkaline with sodium hydroxide and the ammonia is distilled into 50.0 mL of 0.500 M hydrochloric acid. The excess hydrochloric acid needs 40.0 mL of 0.2500 M sodium hydroxide to titrate. (N = 14.01, H = 1.008, C = 12.01, O = 16.00, S = 32.06)

2. Describe the steps and chemistry of the Kjeldahl method for determining nitrogen. Why is a back titration used here? (10 marks)', '1. Digestion: the sample is heated with concentrated sulphuric acid, with potassium sulphate (to raise the boiling point) and a catalyst such as copper sulphate; all nitrogen is converted to ammonium sulphate, (NH4)2SO4. 2. Distillation: the digest is made strongly alkaline with sodium hydroxide, which releases ammonia, NH4+ + OH- -> NH3 + H2O, and the ammonia is distilled into a measured excess of standard hydrochloric acid, NH3 + HCl -> NH4Cl. 3. Titration: the HCl that was not used by the ammonia is titrated with standard sodium hydroxide. Moles of NH3 = moles of HCl added - moles of NaOH used. A back titration is used because ammonia is a volatile gas and a weak base; collecting it in a known excess of strong acid ensures no loss, and the titration of a strong acid with a strong base gives a sharp end point.', null, '[{"point": "Digestion: organic/ amide N converted to NH4+ (ammonium sulphate) by hot concentrated H2SO4 with catalyst (e.g. K2SO4 to raise boiling point, Cu or Se catalyst)", "marks": 3}, {"point": "Distillation: excess NaOH liberates NH3 (NH4+ + OH- -> NH3 + H2O), distilled into a known excess of standard HCl (receiving flask)", "marks": 3}, {"point": "Titration of excess HCl with standard NaOH (back titration); N found by difference", "marks": 2}, {"point": "Reason for back titration: ammonia is volatile/ a weak base, a known excess acid traps it completely and the end point with a strong base against a strong acid is sharp", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case2', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC2Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Analysis of a nitrogen fertiliser
A farmers'' cooperative sells a bag of fertiliser labelled as "urea". A laboratory chemist checks the nitrogen content by the Kjeldahl method. A 1.00 g sample is digested with concentrated sulphuric acid and a catalyst, which converts all nitrogen to ammonium sulphate. The mixture is made alkaline with sodium hydroxide and the ammonia is distilled into 50.0 mL of 0.500 M hydrochloric acid. The excess hydrochloric acid needs 40.0 mL of 0.2500 M sodium hydroxide to titrate. (N = 14.01, H = 1.008, C = 12.01, O = 16.00, S = 32.06)

3. Calculate the percentage of nitrogen in the sample. Compare it with the percentage of nitrogen in pure urea, CO(NH2)2, and state what percentage of the sample could be urea if urea were the only source of nitrogen. (10 marks)', 'HCl taken = 50.0 mL x 0.500 M = 25.0 mmol. Excess HCl = NaOH used = 40.0 mL x 0.2500 M = 10.0 mmol. HCl that reacted with ammonia = 25.0 - 10.0 = 15.0 mmol, so the sample held 15.0 mmol of nitrogen. Mass of nitrogen = 15.0 x 10^-3 mol x 14.01 g/mol = 0.2102 g; percentage N = 0.2102 / 1.00 x 100 = 21.0%. Pure urea, CO(NH2)2, has M = 12.01 + 16.00 + 2(14.01 + 2 x 1.008) = 60.06 g/mol and 28.02 g of N, i.e. 46.6% N. If urea were the only source of nitrogen, the sample would contain 21.0 / 46.6 = 45% urea. Commercial urea contains about 46% N, so this product is far below its label (or is a different fertiliser such as ammonium sulphate, 21.2% N, which matches the result well) and should be reported as mislabelled.', null, '[{"point": "HCl added = 0.0500 L x 0.500 = 25.0 mmol; NaOH used = 40.0 x 0.2500 = 10.0 mmol; HCl used by NH3 = 15.0 mmol = moles N", "marks": 3}, {"point": "Mass N = 15.0 x 10^-3 x 14.01 = 0.210 g, so 21.0% N in the sample", "marks": 3}, {"point": "Pure urea: 28.02 / 60.06 x 100 = 46.6% N", "marks": 2}, {"point": "Urea content if only source = 21.0 / 46.6 = 45% (so the product is far below a ''urea'' label; mostly something else, so false labelling)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case2', 3, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC2Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Analysis of a nitrogen fertiliser
A farmers'' cooperative sells a bag of fertiliser labelled as "urea". A laboratory chemist checks the nitrogen content by the Kjeldahl method. A 1.00 g sample is digested with concentrated sulphuric acid and a catalyst, which converts all nitrogen to ammonium sulphate. The mixture is made alkaline with sodium hydroxide and the ammonia is distilled into 50.0 mL of 0.500 M hydrochloric acid. The excess hydrochloric acid needs 40.0 mL of 0.2500 M sodium hydroxide to titrate. (N = 14.01, H = 1.008, C = 12.01, O = 16.00, S = 32.06)

4. Compare urea, ammonium nitrate and ammonium sulphate as nitrogen fertilisers by calculating the percentage of nitrogen in each. State one other advantage or disadvantage of each. (NH4NO3 = 80.04, (NH4)2SO4 = 132.14) (10 marks)', 'Urea: 28.02 / 60.06 = 46.6% N. Ammonium nitrate: 28.02 / 80.04 = 35.0% N. Ammonium sulphate: 28.02 / 132.14 = 21.2% N. Urea has the highest nitrogen content, so it is cheapest to transport and spread, but in warm, moist conditions it is hydrolysed to ammonia and some nitrogen is lost to the air unless it is worked into the soil. Ammonium nitrate gives both immediately available nitrate and slower ammonium nitrogen, but it is a strong oxidiser that needs careful storage, and nitrate is easily leached. Ammonium sulphate has the lowest percentage of nitrogen but supplies sulphur, which is also a plant nutrient; it makes soils more acidic with repeated use.', null, '[{"point": "Urea 46.6%; NH4NO3 2 x 14.01 / 80.04 = 35.0%; (NH4)2SO4 28.02 / 132.14 = 21.2%", "marks": 4}, {"point": "Urea: highest N, cheap to transport, but loses NH3 by volatilisation if not incorporated", "marks": 2}, {"point": "Ammonium nitrate: quick (nitrate) and slow (ammonium) N, but strong oxidiser/ storage hazard and leaching of nitrate", "marks": 2}, {"point": "Ammonium sulphate: lower N but also supplies sulphur; acidifies soil", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case2', 4, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC2Q4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2: Analysis of a nitrogen fertiliser
A farmers'' cooperative sells a bag of fertiliser labelled as "urea". A laboratory chemist checks the nitrogen content by the Kjeldahl method. A 1.00 g sample is digested with concentrated sulphuric acid and a catalyst, which converts all nitrogen to ammonium sulphate. The mixture is made alkaline with sodium hydroxide and the ammonia is distilled into 50.0 mL of 0.500 M hydrochloric acid. The excess hydrochloric acid needs 40.0 mL of 0.2500 M sodium hydroxide to titrate. (N = 14.01, H = 1.008, C = 12.01, O = 16.00, S = 32.06)

5. Explain two harmful effects on the environment of using too much nitrogen fertiliser, and suggest two ways of reducing them. (10 marks)', 'Excess fertiliser nitrogen not taken up by the crop is converted to nitrate, which is very soluble and leaches into groundwater and runs off into streams. Nitrate in drinking water is a health risk (especially to infants), and nutrients in water bodies cause eutrophication: algae multiply, die and are decomposed by bacteria that use up dissolved oxygen, killing fish. Nitrogen is also lost to the air as ammonia and as nitrous oxide from denitrification, a greenhouse gas that also depletes ozone, and nitrification of ammonium acidifies soil. To reduce the effects: apply fertiliser according to soil tests and crop needs, in small split doses at times when plants can use it; incorporate it into the soil; use slow-release fertilisers or nitrification/ urease inhibitors; add organic manure and grow legumes in rotation; and keep vegetated buffer strips beside streams.', null, '[{"point": "Leaching of nitrate into groundwater/ streams (drinking-water risk, WHO nitrate limit) and eutrophication (algal bloom, oxygen depletion, fish kills)", "marks": 3}, {"point": "Ammonia volatilisation and nitrous oxide (N2O, a greenhouse gas) emissions from soil; soil acidification by ammonium", "marks": 3}, {"point": "Reduce: apply the right amount at the right time (soil test, split doses), place/ incorporate fertiliser, use slow-release fertilisers or urease inhibitors, use organic manure/ legumes in rotation, buffer strips near streams", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case2', 5, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC2Q5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 3: Acidic soil and liming
Farmers in a high-rainfall hill area find that crops grow poorly on a field whose soil has a pH of 4.8. A test shows that the soil has an exchangeable acidity of 1.0 cmol(+) per kg (0.010 mol of H+ equivalent per kg) and that the top soil layer to be limed has a mass of 2.0 x 10^6 kg per hectare. The extension officer recommends liming with ground limestone (CaCO3). (Ca = 40.08, C = 12.01, O = 16.00, H = 1.008)

1. Explain why soils in areas of heavy rainfall tend to become acidic. (10 marks)', 'Heavy rain percolating through the soil washes out the basic cations (calcium, magnesium, potassium and sodium) that are held on clay and humus, and these are replaced on the exchange sites by hydrogen ions and aluminium ions, so the soil becomes acidic. Rainwater is itself slightly acidic because dissolved CO2 forms carbonic acid (pH about 5.6), and polluted rain adds sulphuric and nitric acids. Decay of organic matter and respiration of roots produce carbonic and organic acids; nitrification of ammonium-based fertilisers (NH4+ + 2O2 -> NO3- + 2H+ + H2O) releases H+; crops remove basic cations; and aluminium ions hydrolyse (Al3+ + H2O -> Al(OH)2+ + H+), adding further acidity.', null, '[{"point": "Rain leaches basic cations (Ca2+, Mg2+, K+, Na+) from the exchange sites and they are replaced by H+ and Al3+", "marks": 4}, {"point": "Rain is itself slightly acidic (carbonic acid, pH about 5.6), and acid rain (H2SO4, HNO3) adds more acid", "marks": 2}, {"point": "Organic matter decay produces organic and carbonic acids; nitrification of ammonium fertilisers releases H+; crop removal of bases; Al3+ hydrolysis releases H+", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case3', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC3Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC3Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 3: Acidic soil and liming
Farmers in a high-rainfall hill area find that crops grow poorly on a field whose soil has a pH of 4.8. A test shows that the soil has an exchangeable acidity of 1.0 cmol(+) per kg (0.010 mol of H+ equivalent per kg) and that the top soil layer to be limed has a mass of 2.0 x 10^6 kg per hectare. The extension officer recommends liming with ground limestone (CaCO3). (Ca = 40.08, C = 12.01, O = 16.00, H = 1.008)

2. State two effects of strongly acidic soil on plant growth and nutrient availability. (10 marks)', 'In strongly acidic soils (pH below about 5) aluminium (and manganese) ions dissolve and are toxic to roots, which become short and stunted, limiting uptake of water and nutrients. Phosphate reacts with iron and aluminium to form insoluble compounds and is ''fixed'' so it is unavailable to plants, while calcium, magnesium and molybdenum become deficient because they are leached or held strongly. Useful soil organisms, including nitrogen-fixing bacteria such as Rhizobium and the bacteria that decompose organic matter, are less active. As a result crop yields and the efficiency of fertilisers fall; most crops grow best at pH 6-7.', null, '[{"point": "Aluminium and manganese become soluble at pH below about 5 and are toxic to roots", "marks": 4}, {"point": "Phosphate is fixed as insoluble iron/ aluminium phosphates; Ca, Mg, Mo become deficient; nitrogen-fixing bacteria and microbial activity decrease", "marks": 4}, {"point": "Overall poorer root growth, yields and fertiliser efficiency; most crops grow best at pH about 6-7", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case3', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC3Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC3Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC3Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC3Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 3: Acidic soil and liming
Farmers in a high-rainfall hill area find that crops grow poorly on a field whose soil has a pH of 4.8. A test shows that the soil has an exchangeable acidity of 1.0 cmol(+) per kg (0.010 mol of H+ equivalent per kg) and that the top soil layer to be limed has a mass of 2.0 x 10^6 kg per hectare. The extension officer recommends liming with ground limestone (CaCO3). (Ca = 40.08, C = 12.01, O = 16.00, H = 1.008)

3. Calculate the mass of pure CaCO3 needed per hectare to neutralise the exchangeable acidity. (CaCO3 + 2H+ -> Ca2+ + H2O + CO2) (10 marks)', 'Total acidity to neutralise = 0.010 mol H+ per kg x 2.0 x 10^6 kg = 2.0 x 10^4 mol H+ per hectare. CaCO3 + 2H+ -> Ca2+ + H2O + CO2: one mole of CaCO3 neutralises two moles of H+, so moles of CaCO3 = 2.0 x 10^4 / 2 = 1.0 x 10^4 mol. Molar mass of CaCO3 = 40.08 + 12.01 + 3 x 16.00 = 100.09 g/mol, so the mass = 1.0 x 10^4 x 100.09 g = 1.0 x 10^6 g = 1.0 tonne per hectare. In practice the amount is adjusted for the purity and fineness of the lime and the target pH.', null, '[{"point": "Acidity per hectare = 0.010 mol/kg x 2.0 x 10^6 kg = 2.0 x 10^4 mol of H+", "marks": 3}, {"point": "From the equation 2 mol H+ react with 1 mol CaCO3, so CaCO3 needed = 1.0 x 10^4 mol", "marks": 3}, {"point": "M(CaCO3) = 100.09; mass = 1.0 x 10^4 x 100.09 = 1.0 x 10^6 g = about 1.0 tonne per hectare", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case3', 3, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC3Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC3Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC3Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC3Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 3: Acidic soil and liming
Farmers in a high-rainfall hill area find that crops grow poorly on a field whose soil has a pH of 4.8. A test shows that the soil has an exchangeable acidity of 1.0 cmol(+) per kg (0.010 mol of H+ equivalent per kg) and that the top soil layer to be limed has a mass of 2.0 x 10^6 kg per hectare. The extension officer recommends liming with ground limestone (CaCO3). (Ca = 40.08, C = 12.01, O = 16.00, H = 1.008)

4. Compare the neutralising power of CaCO3, quicklime (CaO) and slaked lime (Ca(OH)2) per tonne, taking CaCO3 as 100%. (CaO = 56.08, Ca(OH)2 = 74.09) Which would you recommend to farmers and why? (10 marks)', 'Each mole of CaCO3, CaO and Ca(OH)2 neutralises 2 mol of H+, so the neutralising power per unit mass is inversely proportional to the molar mass. Relative to CaCO3 (100%): CaO = 100.09 / 56.08 = 178%; Ca(OH)2 = 100.09 / 74.09 = 135%. Quicklime and slaked lime therefore need less mass and act quickly, but they are caustic, dusty and harmful to skin and eyes, may scorch plants and cause over-liming if misjudged. Ground limestone is cheap, safe to handle, acts slowly and gives a longer-lasting effect with little risk of over-liming, so it is generally recommended; dolomite (CaCO3.MgCO3) is used where magnesium is also deficient.', null, '[{"point": "Neutralising value = 100.09 / M: CaO 100.09 / 56.08 = 178%; Ca(OH)2 100.09 / 74.09 = 135% (each neutralises 2 mol H+ per mole, same as CaCO3)", "marks": 5}, {"point": "CaO and Ca(OH)2 act faster but are caustic, hard to handle, and can burn crops/ overliming; ground limestone is cheap, safe, slow and long lasting; recommend ground limestone (or dolomite for Mg)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case3', 4, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC3Q4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC3Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC3Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC3Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 3: Acidic soil and liming
Farmers in a high-rainfall hill area find that crops grow poorly on a field whose soil has a pH of 4.8. A test shows that the soil has an exchangeable acidity of 1.0 cmol(+) per kg (0.010 mol of H+ equivalent per kg) and that the top soil layer to be limed has a mass of 2.0 x 10^6 kg per hectare. The extension officer recommends liming with ground limestone (CaCO3). (Ca = 40.08, C = 12.01, O = 16.00, H = 1.008)

5. Describe how the pH of the soil should be measured in the laboratory, mentioning the calibration of the pH meter. (10 marks)', 'Air-dry the soil and pass it through a 2 mm sieve. Mix a weighed amount with distilled water (or 0.01 M CaCl2 solution) in a fixed ratio, commonly 1 : 2.5 soil to liquid, stir well and let it stand for about 30 minutes, stirring occasionally. Calibrate the pH meter (glass and reference electrode) with at least two standard buffer solutions, for example pH 4.00 and pH 7.00, at the same temperature as the sample, rinsing the electrode with distilled water between solutions. Place the electrode in the supernatant (just above the settled soil), wait for a steady reading and record the pH, noting the soil : liquid ratio and whether water or CaCl2 was used, because the measured pH depends on both (CaCl2 gives a value about 0.5 unit lower).', null, '[{"point": "Prepare suspension: air-dried sieved soil mixed with water (commonly 1:2.5 soil : water) or 0.01 M CaCl2, stir and stand about 30 min", "marks": 3}, {"point": "Calibrate the glass electrode with two buffers (e.g. pH 4.00 and 7.00 or 7.00 and 9.2) bracketing the sample, at the same temperature; rinse electrode between solutions", "marks": 4}, {"point": "Immerse electrode in the settled suspension (not in the sediment), read the stable value, record; record the ratio and solution used because results depend on it", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case3', 5, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC3Q5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC3Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC3Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC3Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 4: Plastic waste
A town collects its household waste, which contains plastic bags (polyethene), drinking-water bottles (poly(ethylene terephthalate), PET), pipes and packaging (poly(vinyl chloride), PVC) and food boxes (polystyrene). Most of the waste is dumped and some is burnt in the open. The municipal health officer asks a chemist to explain the problem and suggest solutions. (C = 12.01, H = 1.008, Cl = 35.45)

1. Write the equation for the polymerisation of ethene to polyethene and explain the difference between low-density (LDPE) and high-density polyethene (HDPE). (10 marks)', 'Ethene undergoes addition polymerisation: n CH2=CH2 -> (-CH2-CH2-)n. LDPE is made at high pressure and temperature by a free-radical process, giving long chains with many side branches that prevent the chains from packing closely together; it has low density, is soft, flexible and transparent and is used for carrier bags and films. HDPE is made at low pressure with a Ziegler-Natta (or similar) catalyst and has linear chains with very little branching; the chains pack closely, forming a more crystalline material with a higher density, strength and stiffness, used for bottles, containers and pipes.', null, '[{"point": "n CH2=CH2 -> (-CH2-CH2-)n by addition polymerisation (free radical at high pressure for LDPE; Ziegler-Natta catalyst for HDPE)", "marks": 4}, {"point": "LDPE: highly branched chains, cannot pack closely, low density, soft and flexible (carrier bags, films)", "marks": 3}, {"point": "HDPE: linear chains pack closely, higher density, more crystalline, stronger and stiffer (bottles, pipes)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case4', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC4Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC4Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC4Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC4Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 4: Plastic waste
A town collects its household waste, which contains plastic bags (polyethene), drinking-water bottles (poly(ethylene terephthalate), PET), pipes and packaging (poly(vinyl chloride), PVC) and food boxes (polystyrene). Most of the waste is dumped and some is burnt in the open. The municipal health officer asks a chemist to explain the problem and suggest solutions. (C = 12.01, H = 1.008, Cl = 35.45)

2. Distinguish thermoplastics from thermosetting plastics with examples, and explain why the distinction matters for recycling. (10 marks)', 'Thermoplastics consist of long linear or slightly branched chains held together by weak intermolecular forces. They soften when heated and harden when cooled, and the process can be repeated; examples are polyethene, PVC, PET and polystyrene. Thermosetting plastics have chains joined by strong covalent cross-links forming a three-dimensional network when they are first moulded; they cannot be softened by reheating (they char instead); examples are Bakelite, melamine-formaldehyde and epoxy resins. Because thermoplastics can be melted and remoulded they can be mechanically recycled (after sorting by type), while thermosets cannot be remelted and are usually ground for use as filler, burnt for energy recovery or landfilled.', null, '[{"point": "Thermoplastics: linear/ lightly branched chains held by weak forces; soften on heating and can be remoulded (polyethene, PVC, PET, polystyrene)", "marks": 4}, {"point": "Thermosets: extensively cross-linked network; set permanently, do not soften on reheating (Bakelite, melamine, epoxy)", "marks": 3}, {"point": "Recycling: thermoplastics can be melted and reformed; thermosets cannot, so they are ground as filler, burnt for energy or landfilled", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case4', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC4Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC4Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC4Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC4Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 4: Plastic waste
A town collects its household waste, which contains plastic bags (polyethene), drinking-water bottles (poly(ethylene terephthalate), PET), pipes and packaging (poly(vinyl chloride), PVC) and food boxes (polystyrene). Most of the waste is dumped and some is burnt in the open. The municipal health officer asks a chemist to explain the problem and suggest solutions. (C = 12.01, H = 1.008, Cl = 35.45)

3. Explain why open burning of the plastic waste is dangerous, particularly for PVC. (10 marks)', 'Burning plastics in the open is incomplete, at low temperature, and gives carbon monoxide, soot and fine particles, together with many toxic organic compounds, which cause respiratory and other diseases. Burning PVC (CH2-CHCl)n releases hydrogen chloride gas, which is corrosive, damages lungs and forms hydrochloric acid in moist air, and at low temperatures chlorinated organic compounds such as dioxins and furans, which are very toxic, persist in the environment and accumulate in food chains. Burning all plastics also adds carbon dioxide, and the ash may contain heavy-metal compounds from stabilisers and pigments. Controlled incineration at high temperature with gas scrubbers, or better, sorting and recycling, avoids these problems.', null, '[{"point": "Incomplete combustion gives CO, soot/ particulates and many toxic organic compounds; smoke is a respiratory hazard", "marks": 3}, {"point": "PVC releases hydrogen chloride (corrosive, forms hydrochloric acid / acid rain) and can form dioxins and furans (toxic, persistent, cancer-causing)", "marks": 4}, {"point": "Also CO2 (greenhouse) and heavy-metal additive residues in ash; disposal alternatives: sorting, controlled high-temperature incinerators with scrubbers", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case4', 3, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC4Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC4Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC4Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC4Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 4: Plastic waste
A town collects its household waste, which contains plastic bags (polyethene), drinking-water bottles (poly(ethylene terephthalate), PET), pipes and packaging (poly(vinyl chloride), PVC) and food boxes (polystyrene). Most of the waste is dumped and some is burnt in the open. The municipal health officer asks a chemist to explain the problem and suggest solutions. (C = 12.01, H = 1.008, Cl = 35.45)

4. Polyethene sample A has an average molar mass of 280 000 g/mol and PVC sample B has an average molar mass of 125 000 g/mol. Calculate the average degree of polymerisation (number of repeat units) of each. (Repeat unit of polyethene C2H4 = 28.05; of PVC C2H3Cl = 62.50) (10 marks)', 'The degree of polymerisation n = molar mass of the polymer / molar mass of the repeat unit. Polyethene (repeat unit -CH2-CH2-, M = 2 x 12.01 + 4 x 1.008 = 28.05): n = 280 000 / 28.05 = 9 982, i.e. about 10 000 monomer units per chain. PVC (repeat unit -CH2-CHCl-, M = 2 x 12.01 + 3 x 1.008 + 35.45 = 62.50): n = 125 000 / 62.50 = 2 000. Real samples contain chains of different lengths, so these are average values.', null, '[{"point": "Degree of polymerisation = polymer molar mass / repeat-unit mass", "marks": 2}, {"point": "Polyethene: 280 000 / 28.05 = about 9 980 (about 10 000) units", "marks": 4}, {"point": "PVC: 125 000 / 62.50 = 2 000 units", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case4', 4, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC4Q4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC4Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC4Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC4Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 4: Plastic waste
A town collects its household waste, which contains plastic bags (polyethene), drinking-water bottles (poly(ethylene terephthalate), PET), pipes and packaging (poly(vinyl chloride), PVC) and food boxes (polystyrene). Most of the waste is dumped and some is burnt in the open. The municipal health officer asks a chemist to explain the problem and suggest solutions. (C = 12.01, H = 1.008, Cl = 35.45)

5. Suggest biodegradable alternatives to plastic bags and bottles, and outline a waste-management hierarchy for plastics that the town could adopt. (10 marks)', 'Biodegradable alternatives include polylactic acid (PLA), a polyester made from lactic acid obtained by fermenting starch or sugar, and polyhydroxyalkanoates produced by bacteria, whose ester links are hydrolysed by micro-organisms; also starch-based films. Non-plastic alternatives such as cloth, jute or paper bags and reusable metal or glass bottles are better still. A suitable hierarchy is: (1) reduce, e.g. restrict single-use bags and charge for them; (2) reuse containers and bottles; (3) recycle, with source separation and sorting by resin identification code, so PET bottles can be made into fibre or new bottles and polyethene into pipes or sheets; (4) recover energy from non-recyclable plastic in controlled incinerators with gas cleaning; (5) only residues go to a properly engineered landfill. Public education and a collection system are needed to make it work.', null, '[{"point": "Alternatives: polylactic acid (PLA, from starch/ sugar by fermentation, ester links), polyhydroxyalkanoates, starch-based films; paper, cloth or jute bags; reusable bottles", "marks": 5}, {"point": "Hierarchy: reduce (ban/ charge for bags), reuse, recycle (sort by resin code, PET into fibre/ bottles), recover energy, and last landfill; collection and public awareness", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case4', 5, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC4Q5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC4Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC4Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC4Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 5: Batteries and electrochemical cells
A Daniell cell is set up in the laboratory with a zinc electrode in 1.0 M ZnSO4 solution and a copper electrode in 1.0 M CuSO4 solution, connected by a salt bridge. The standard electrode potentials are E0(Zn2+/Zn) = -0.76 V and E0(Cu2+/Cu) = +0.34 V. Students also study the lead-acid battery used in vehicles and solar-powered lighting systems. (F = 96 485 C/mol, R = 8.314 J/(mol K))

1. Write the cell notation and the electrode half-reactions of the Daniell cell. State the direction of electron flow and the function of the salt bridge. (10 marks)', 'Cell notation: Zn(s) | Zn2+(aq, 1 M) || Cu2+(aq, 1 M) | Cu(s). At the zinc electrode (anode) oxidation occurs: Zn -> Zn2+ + 2e-. At the copper electrode (cathode) reduction occurs: Cu2+ + 2e- -> Cu. Overall: Zn + Cu2+ -> Zn2+ + Cu. Electrons flow through the external wire from zinc (negative terminal) to copper (positive terminal). The salt bridge (a U-tube with an inert electrolyte such as KNO3 or KCl in agar) completes the electrical circuit by allowing ions to migrate, maintains electrical neutrality in both half-cells (anions move towards the anode compartment and cations towards the cathode compartment), keeps the two solutions from mixing and minimises the liquid junction potential.', null, '[{"point": "Notation Zn | Zn2+ (1 M) || Cu2+ (1 M) | Cu; anode (oxidation): Zn -> Zn2+ + 2e-; cathode (reduction): Cu2+ + 2e- -> Cu; overall Zn + Cu2+ -> Zn2+ + Cu", "marks": 5}, {"point": "Electrons flow in the external wire from zinc (anode, negative) to copper (cathode, positive)", "marks": 2}, {"point": "Salt bridge: completes the circuit by allowing ions to move, keeps each half-cell electrically neutral, prevents mixing of solutions and reduces liquid junction potential", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case5', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC5Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC5Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC5Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC5Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 5: Batteries and electrochemical cells
A Daniell cell is set up in the laboratory with a zinc electrode in 1.0 M ZnSO4 solution and a copper electrode in 1.0 M CuSO4 solution, connected by a salt bridge. The standard electrode potentials are E0(Zn2+/Zn) = -0.76 V and E0(Cu2+/Cu) = +0.34 V. Students also study the lead-acid battery used in vehicles and solar-powered lighting systems. (F = 96 485 C/mol, R = 8.314 J/(mol K))

2. Calculate E0 of the cell, the standard free energy change and the equilibrium constant at 298 K for the cell reaction. (10 marks)', 'E0 cell = E0(cathode) - E0(anode) = 0.34 - (-0.76) = +1.10 V. The standard Gibbs energy change dG0 = -nFE0 = -2 x 96 485 C/mol x 1.10 V = -212 267 J/mol, i.e. about -212 kJ/mol; the negative value shows the reaction is spontaneous. The equilibrium constant follows from dG0 = -RT ln K, or log K = nE0 / 0.0592 at 298 K = 2 x 1.10 / 0.0592 = 37.16, so K = 1.5 x 10^37. The reaction goes essentially to completion.', null, '[{"point": "E0cell = E0(cathode) - E0(anode) = 0.34 - (-0.76) = 1.10 V", "marks": 3}, {"point": "dG0 = -nFE0 = -2 x 96 485 x 1.10 = -212 kJ/mol", "marks": 3}, {"point": "log K = nE0 / 0.0592 = 2 x 1.10 / 0.0592 = 37.2, K = about 1.5 x 10^37 (reaction goes essentially to completion)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case5', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC5Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC5Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC5Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC5Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 5: Batteries and electrochemical cells
A Daniell cell is set up in the laboratory with a zinc electrode in 1.0 M ZnSO4 solution and a copper electrode in 1.0 M CuSO4 solution, connected by a salt bridge. The standard electrode potentials are E0(Zn2+/Zn) = -0.76 V and E0(Cu2+/Cu) = +0.34 V. Students also study the lead-acid battery used in vehicles and solar-powered lighting systems. (F = 96 485 C/mol, R = 8.314 J/(mol K))

3. Calculate the cell potential when [Zn2+] = 0.010 M and [Cu2+] = 1.0 M at 298 K. State what happens to the cell potential as the cell discharges. (10 marks)', 'The Nernst equation for the cell reaction Zn + Cu2+ -> Zn2+ + Cu with n = 2 is E = E0 - (0.0592 / 2) log([Zn2+] / [Cu2+]). Substituting: E = 1.10 - 0.0296 x log(0.010 / 1.0) = 1.10 - 0.0296 x (-2) = 1.10 + 0.0592 = 1.159 V, about 1.16 V. As the cell discharges the concentration of Zn2+ increases and that of Cu2+ decreases, so the reaction quotient Q increases and the cell potential decreases steadily; when Q reaches K the potential is zero and no more current flows (a dead cell).', null, '[{"point": "Nernst equation E = E0 - (0.0592 / n) log([Zn2+] / [Cu2+])", "marks": 3}, {"point": "E = 1.10 - 0.0296 x log(0.010 / 1.0) = 1.10 + 0.0592 = 1.159 V (about 1.16 V)", "marks": 4}, {"point": "As the cell discharges [Zn2+] rises and [Cu2+] falls, Q increases, E falls; E becomes zero at equilibrium (flat battery)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case5', 3, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC5Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC5Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC5Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC5Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 5: Batteries and electrochemical cells
A Daniell cell is set up in the laboratory with a zinc electrode in 1.0 M ZnSO4 solution and a copper electrode in 1.0 M CuSO4 solution, connected by a salt bridge. The standard electrode potentials are E0(Zn2+/Zn) = -0.76 V and E0(Cu2+/Cu) = +0.34 V. Students also study the lead-acid battery used in vehicles and solar-powered lighting systems. (F = 96 485 C/mol, R = 8.314 J/(mol K))

4. Write the reactions at the electrodes of a lead-acid battery during discharge and explain why the density of the electrolyte falls as it discharges. (10 marks)', 'During discharge, at the negative plate lead is oxidised: Pb + SO4^2- -> PbSO4 + 2e-. At the positive plate lead dioxide is reduced: PbO2 + 4H+ + SO4^2- + 2e- -> PbSO4 + 2H2O. The overall reaction is Pb + PbO2 + 2H2SO4 -> 2PbSO4 + 2H2O, with a cell potential of about 2 V (six cells in series give 12 V). Sulphuric acid is consumed and water is produced, so the electrolyte becomes more dilute and its density falls (from about 1.28 g/mL when fully charged); a hydrometer reading therefore shows the state of charge. On charging, the reactions are reversed by an external current and the acid is regenerated.', null, '[{"point": "Anode (negative): Pb + SO4^2- -> PbSO4 + 2e-; cathode (positive): PbO2 + 4H+ + SO4^2- + 2e- -> PbSO4 + 2H2O; overall Pb + PbO2 + 2H2SO4 -> 2PbSO4 + 2H2O", "marks": 6}, {"point": "Sulphuric acid is used up and water is formed, so the electrolyte becomes more dilute and its density falls (density measured with a hydrometer shows state of charge); recharging reverses the reactions", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case5', 4, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC5Q4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC5Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC5Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC5Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 5: Batteries and electrochemical cells
A Daniell cell is set up in the laboratory with a zinc electrode in 1.0 M ZnSO4 solution and a copper electrode in 1.0 M CuSO4 solution, connected by a salt bridge. The standard electrode potentials are E0(Zn2+/Zn) = -0.76 V and E0(Cu2+/Cu) = +0.34 V. Students also study the lead-acid battery used in vehicles and solar-powered lighting systems. (F = 96 485 C/mol, R = 8.314 J/(mol K))

5. Distinguish between primary and secondary cells. State two advantages of lithium-ion batteries over lead-acid batteries and two precautions for disposing of used batteries. (10 marks)', 'In a primary cell the cell reaction is not reversible, so it cannot be recharged and is discarded when used up (e.g. zinc-carbon and alkaline dry cells). In a secondary cell the reactions can be reversed by passing current in the opposite direction, so the cell can be recharged many times (lead-acid, nickel-metal hydride, lithium-ion). Lithium-ion batteries store much more energy per unit mass and volume (so are light and compact), have low self-discharge and no memory effect, and last for many charge cycles, while lead-acid batteries are heavy but cheap and deliver high starting current. Used batteries contain toxic or corrosive materials (lead, sulphuric acid, cadmium, mercury, cobalt), so they must be collected separately and sent for recycling, not burnt or dumped, and leaking acid must be contained and neutralised.', null, '[{"point": "Primary: reactions not reversible, cannot be recharged (dry cell, alkaline cell); secondary: reversible, can be recharged (lead-acid, Li-ion, Ni-MH)", "marks": 4}, {"point": "Li-ion advantages: higher energy density per mass (lighter), no memory effect, low self-discharge, more charge cycles", "marks": 3}, {"point": "Disposal: collect separately and recycle (lead, acid, cobalt, lithium, mercury/ cadmium), never burn or dump; neutralise/ contain acid spills", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case5', 5, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC5Q5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC5Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC5Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC5Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 6: Limestone, lime and cement
A construction materials company operates a small plant that burns limestone to make quicklime and also grinds clinker to make Portland cement. The plant''s chemist is asked to explain the chemistry of the processes and to estimate the carbon dioxide released. (Ca = 40.08, C = 12.01, O = 16.00, H = 1.008)

1. Name the main raw materials of Portland cement and describe, with equations, the chemical changes that take place as the raw mix passes through a rotary kiln. (10 marks)', 'The main raw materials are limestone, which supplies calcium oxide, and clay or shale, which supplies silica (SiO2), alumina (Al2O3) and iron(III) oxide; gypsum is added later. The finely ground and blended raw mix enters the rotary kiln. In the upper, cooler part the water is driven off and clay decomposes. At about 600-900 degrees C limestone is calcined: CaCO3 -> CaO + CO2. In the hottest zone (about 1400-1450 degrees C) lime reacts with silica, alumina and iron oxide to form clinker compounds: tricalcium silicate (3CaO.SiO2), dicalcium silicate (2CaO.SiO2), tricalcium aluminate (3CaO.Al2O3) and tetracalcium aluminoferrite. The red-hot nodules are cooled rapidly and ground with about 3-5% gypsum to give Portland cement.', null, '[{"point": "Raw materials: limestone (CaCO3) for lime and clay/ shale (silica, alumina, iron oxide); gypsum added after burning", "marks": 2}, {"point": "Drying and calcination at about 600-900 degrees C: CaCO3 -> CaO + CO2; clay loses water", "marks": 3}, {"point": "Clinkering at about 1400-1450 degrees C: CaO combines with silica, alumina and iron oxide forming calcium silicates (C3S = Ca3SiO5, C2S), calcium aluminate and aluminoferrite; cooling gives clinker, ground with gypsum", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case6', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC6Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC6Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC6Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC6Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 6: Limestone, lime and cement
A construction materials company operates a small plant that burns limestone to make quicklime and also grinds clinker to make Portland cement. The plant''s chemist is asked to explain the chemistry of the processes and to estimate the carbon dioxide released. (Ca = 40.08, C = 12.01, O = 16.00, H = 1.008)

2. A kiln burns 1.00 tonne (1000 kg) of limestone that is 95.0% CaCO3 to quicklime. Calculate the mass of CaO produced and the mass of CO2 released, assuming complete decomposition of CaCO3. (CaCO3 = 100.09, CaO = 56.08, CO2 = 44.01) (10 marks)', 'CaCO3 in the limestone = 0.950 x 1000 kg = 950 kg. Amount = 950 kg / 100.09 kg per kmol = 9.49 kmol. From CaCO3 -> CaO + CO2, 9.49 kmol of CaO and 9.49 kmol of CO2 are formed. Mass of CaO = 9.49 x 56.08 = 532 kg. Mass of CO2 = 9.49 x 44.01 = 418 kg (a check: 532 + 418 = 950 kg). So about 0.42 tonne of CO2 is released per tonne of limestone calcined, from the chemical reaction alone, before counting the CO2 from the fuel used to heat the kiln.', null, '[{"point": "Mass of CaCO3 = 950 kg = 950 / 100.09 = 9.49 kmol (equation CaCO3 -> CaO + CO2)", "marks": 3}, {"point": "CaO = 9.49 kmol x 56.08 = 532 kg", "marks": 3}, {"point": "CO2 = 9.49 kmol x 44.01 = 418 kg (about 0.42 tonne per tonne of limestone; the remaining 50 kg is impurity)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case6', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC6Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC6Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC6Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC6Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 6: Limestone, lime and cement
A construction materials company operates a small plant that burns limestone to make quicklime and also grinds clinker to make Portland cement. The plant''s chemist is asked to explain the chemistry of the processes and to estimate the carbon dioxide released. (Ca = 40.08, C = 12.01, O = 16.00, H = 1.008)

3. Explain the setting and hardening of cement when mixed with water, and the role of gypsum. (10 marks)', 'When cement is mixed with water, its compounds hydrate. Calcium silicates react with water to form calcium silicate hydrate gel (the main binding phase, with a needle-like network that interlocks) and calcium hydroxide, e.g. 2Ca3SiO5 + 7H2O -> Ca3Si2O7.4H2O + 3Ca(OH)2. Setting is the stiffening that takes place within a few hours; hardening is the slower gain of strength over days and weeks as hydration continues, which is why concrete must be kept moist (cured). Hydration releases heat. Tricalcium aluminate reacts almost instantly with water and would cause flash setting; the gypsum added reacts with it to form insoluble calcium sulphoaluminate (ettringite), which coats the grains and slows this reaction, giving time to place the concrete.', null, '[{"point": "Hydration: calcium silicates react with water forming calcium silicate hydrate gel (C-S-H) and calcium hydroxide, giving strength; calcium aluminate reacts very fast", "marks": 4}, {"point": "Setting = stiffening (hours), hardening = gaining strength over days/ weeks; heat evolved; water curing keeps hydration going", "marks": 3}, {"point": "Gypsum reacts with calcium aluminate to form ettringite, slowing its hydration and preventing flash setting", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case6', 3, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC6Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC6Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC6Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC6Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 6: Limestone, lime and cement
A construction materials company operates a small plant that burns limestone to make quicklime and also grinds clinker to make Portland cement. The plant''s chemist is asked to explain the chemistry of the processes and to estimate the carbon dioxide released. (Ca = 40.08, C = 12.01, O = 16.00, H = 1.008)

4. Describe the chemical changes when quicklime is slaked and when slaked lime mortar hardens in air. Why is slaking hazardous? (10 marks)', 'Slaking is adding water to quicklime: CaO + H2O -> Ca(OH)2. The reaction is strongly exothermic (about 65 kJ per mole), the lime swells and crumbles and the water may boil and spit. When a mortar of slaked lime, sand and water is exposed to air, the water slowly evaporates and the calcium hydroxide reacts with carbon dioxide from the air: Ca(OH)2 + CO2 -> CaCO3 + H2O. The calcium carbonate crystals bind the sand grains together; this carbonation is slow and proceeds from the surface inwards, unlike the hydration of Portland cement. The hazards are the heat and splashing of boiling caustic liquid, and the strongly alkaline (pH about 12.5) solution and dust, which burn skin and eyes and damage lungs; goggles, gloves and protective clothing are needed, and burns are washed with plenty of water.', null, '[{"point": "Slaking: CaO + H2O -> Ca(OH)2, strongly exothermic (about -65 kJ/mol), lime expands and may boil water/ spit", "marks": 4}, {"point": "Hardening of lime mortar: Ca(OH)2 + CO2 -> CaCO3 + H2O by slow carbonation (needs air; slow, unlike hydraulic cement)", "marks": 3}, {"point": "Hazards: heat, steam spatter, caustic (alkaline) solution and dust burn skin and eyes; wear goggles/ gloves", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case6', 4, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC6Q4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC6Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC6Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC6Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 6: Limestone, lime and cement
A construction materials company operates a small plant that burns limestone to make quicklime and also grinds clinker to make Portland cement. The plant''s chemist is asked to explain the chemistry of the processes and to estimate the carbon dioxide released. (Ca = 40.08, C = 12.01, O = 16.00, H = 1.008)

5. State three environmental problems of cement manufacture and one measure to reduce each. (10 marks)', 'Cement manufacture releases large amounts of carbon dioxide, both from the decomposition of limestone (CaCO3 -> CaO + CO2) and from the fuel that heats the kiln. This can be reduced by using blended cements in which part of the clinker is replaced by fly ash, slag or calcined clay, by using waste-derived or biomass fuels and by modern energy-efficient kilns. Fine dust is produced in quarrying, crushing, grinding and in kiln gases; it can be controlled by bag filters or electrostatic precipitators and by enclosing conveyors. Kilns also emit sulphur dioxide and oxides of nitrogen (acid rain and smog precursors), which are reduced by low-sulphur fuel, careful burner design and scrubbing. Quarrying scars the land and causes noise and vibration, so quarries should be planned, controlled and restored with vegetation after use.', null, '[{"point": "CO2 emission from calcination and fuel (about 0.5-0.9 t per tonne of cement): use alternative fuels, blended cements with fly ash or slag (less clinker), energy-efficient kilns", "marks": 4}, {"point": "Dust (particulates) from quarrying, grinding and kilns: bag filters/ electrostatic precipitators, enclosed conveyors", "marks": 3}, {"point": "Gaseous pollutants (SO2, NOx) and quarry land damage/ noise: low-sulphur fuel, scrubbers, quarry restoration and tree planting", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case6', 5, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC6Q5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC6Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC6Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC6Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 7: Fats, oils and soap
A small soap factory buys cooking oil and animal fat. The quality chemist determines the saponification value of a fat sample as follows. 2.00 g of the fat is refluxed with 25.00 mL of 0.500 M alcoholic potassium hydroxide solution. After the reaction is complete, the unused KOH is titrated with 0.500 M hydrochloric acid, which requires 12.20 mL. A blank titration (without fat) needs 25.00 mL of the same acid. (KOH = 56.11)

1. Write the equation for the saponification of a triglyceride with potassium hydroxide, and explain why alcoholic KOH is used and the mixture is refluxed. (10 marks)', 'A triglyceride is hydrolysed in alkaline solution: (RCOO)3C3H5 + 3KOH -> C3H5(OH)3 + 3RCOOK, giving glycerol and the potassium salts of the fatty acids (potassium soaps). Fats are insoluble in water, so the reaction in aqueous alkali is slow; alcohol is used as a solvent in which both the fat and KOH dissolve, so they come into close contact. The mixture is heated under reflux (a condenser fitted vertically on the flask) so that the volatile alcohol condenses and returns to the flask, and the reaction can be run at the boiling point for a long time without loss of solvent, which speeds up the reaction until it is complete.', null, '[{"point": "(RCOO)3C3H5 + 3KOH -> C3H5(OH)3 + 3RCOOK (potassium soap and glycerol)", "marks": 4}, {"point": "Alcohol is a mutual solvent for the fat and the KOH, so they mix and react", "marks": 3}, {"point": "Reflux: heating with a condenser keeps the volatile solvent from escaping and speeds up the slow reaction", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case7', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC7Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC7Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC7Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC7Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 7: Fats, oils and soap
A small soap factory buys cooking oil and animal fat. The quality chemist determines the saponification value of a fat sample as follows. 2.00 g of the fat is refluxed with 25.00 mL of 0.500 M alcoholic potassium hydroxide solution. After the reaction is complete, the unused KOH is titrated with 0.500 M hydrochloric acid, which requires 12.20 mL. A blank titration (without fat) needs 25.00 mL of the same acid. (KOH = 56.11)

2. Calculate the saponification value of the fat (mg of KOH needed to saponify 1 g of fat) and use it to estimate the average molar mass of the triglyceride. (10 marks)', 'Moles of HCl needed for the blank (all KOH) = 25.00 mL x 0.500 = 12.50 mmol; the sample needed 12.20 mL x 0.500 = 6.10 mmol, which is the KOH left over. KOH used by the fat = (25.00 - 12.20) x 0.500 = 6.40 mmol. Mass = 6.40 mmol x 56.11 mg/mmol = 359 mg. SV = 359 mg / 2.00 g = 179.6 mg KOH per gram of fat. Each triglyceride molecule uses 3 KOH, so the average molar mass M = 3 x 56.11 x 1000 / SV = 168 330 / 179.6 = 937 g/mol, which is typical of a triglyceride of fatty acids with about 16-18 carbon atoms (a fat with shorter chains, such as coconut oil, has a higher SV).', null, '[{"point": "KOH consumed by fat = (blank - sample titre) x M = (25.00 - 12.20) x 0.500 = 6.40 mmol", "marks": 3}, {"point": "Mass KOH = 6.40 x 56.11 = 359 mg; SV = 359 / 2.00 = 179.6 mg KOH per g", "marks": 3}, {"point": "1 mol triglyceride needs 3 mol KOH, so M = 3 x 56 110 / SV = 168 330 / 179.6 = about 937 g/mol", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case7', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC7Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC7Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC7Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC7Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 7: Fats, oils and soap
A small soap factory buys cooking oil and animal fat. The quality chemist determines the saponification value of a fat sample as follows. 2.00 g of the fat is refluxed with 25.00 mL of 0.500 M alcoholic potassium hydroxide solution. After the reaction is complete, the unused KOH is titrated with 0.500 M hydrochloric acid, which requires 12.20 mL. A blank titration (without fat) needs 25.00 mL of the same acid. (KOH = 56.11)

3. What does the iodine value of an oil measure? Explain how unsaturation affects the physical state of fats and oils, and what happens when oils are hydrogenated. (10 marks)', 'The iodine value is the number of grams of iodine absorbed by 100 g of fat or oil; because iodine (or ICl) adds across C=C double bonds, it measures the degree of unsaturation (high for drying and liquid oils such as linseed or sunflower oil, low for coconut oil and tallow). Saturated fatty acid chains are straight and pack closely, so saturated fats are solid at room temperature; cis double bonds put bends in the chains, so the molecules cannot pack well, intermolecular forces are weaker, and unsaturated oils are liquid. Hydrogenation with hydrogen and a finely divided nickel catalyst adds H2 across C=C bonds, raising the melting point so that liquid oils become semi-solid fats for margarine or vegetable ghee; partial hydrogenation also converts some cis bonds to trans, forming trans fats that raise the risk of heart disease.', null, '[{"point": "Iodine value: mass of iodine (g) that adds to 100 g of fat; measures the degree of unsaturation (C=C bonds)", "marks": 3}, {"point": "Unsaturated fatty acids have cis bends in the chain, pack poorly, low melting point so liquid oils; saturated chains pack closely so solid fats", "marks": 3}, {"point": "Hydrogenation (H2, nickel catalyst) saturates C=C: liquid oils become solid fats (margarine, vegetable ghee); partial hydrogenation can form trans fats, unhealthy", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case7', 3, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC7Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC7Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC7Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC7Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 7: Fats, oils and soap
A small soap factory buys cooking oil and animal fat. The quality chemist determines the saponification value of a fat sample as follows. 2.00 g of the fat is refluxed with 25.00 mL of 0.500 M alcoholic potassium hydroxide solution. After the reaction is complete, the unused KOH is titrated with 0.500 M hydrochloric acid, which requires 12.20 mL. A blank titration (without fat) needs 25.00 mL of the same acid. (KOH = 56.11)

4. Explain what rancidity is, the two main types, and how it can be prevented in stored oils. (10 marks)', 'Rancidity is the spoilage of fats and oils on storage, giving an unpleasant smell and taste. Hydrolytic rancidity occurs when moisture (and lipase enzymes from micro-organisms) hydrolyses ester links, releasing free fatty acids; for example butyric acid in butter has a strong smell. Oxidative rancidity occurs when atmospheric oxygen attacks the C=C bonds of unsaturated fatty acids in a free-radical chain reaction forming hydroperoxides that break down into volatile aldehydes, ketones and acids; light, heat and traces of copper or iron speed it up. It is prevented by storing oils in airtight, opaque containers in a cool dry place, keeping them away from metals, flushing with nitrogen, and adding antioxidants such as vitamin E (tocopherol), BHT or BHA.', null, '[{"point": "Rancidity = development of unpleasant smell and taste in fats and oils on storage", "marks": 2}, {"point": "Hydrolytic: moisture/ lipase hydrolyses ester links to free fatty acids (butyric acid in butter)", "marks": 2}, {"point": "Oxidative: oxygen attacks C=C bonds (free radical chain reaction) to form peroxides, aldehydes and ketones with odours; speeded by light, heat, metal ions", "marks": 3}, {"point": "Prevention: airtight dark containers, cool dry storage, antioxidants (vitamin E/ BHT), avoid copper/ iron contact, nitrogen flushing", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case7', 4, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC7Q4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC7Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC7Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC7Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 7: Fats, oils and soap
A small soap factory buys cooking oil and animal fat. The quality chemist determines the saponification value of a fat sample as follows. 2.00 g of the fat is refluxed with 25.00 mL of 0.500 M alcoholic potassium hydroxide solution. After the reaction is complete, the unused KOH is titrated with 0.500 M hydrochloric acid, which requires 12.20 mL. A blank titration (without fat) needs 25.00 mL of the same acid. (KOH = 56.11)

5. Describe how vegetable oil can be converted to biodiesel by transesterification, and give two advantages and one disadvantage of biodiesel as a fuel. (10 marks)', 'In transesterification a triglyceride reacts with methanol (or ethanol) in the presence of a base catalyst such as NaOH or KOH at about 60 degrees C: triglyceride + 3CH3OH -> 3RCOOCH3 + glycerol. The fatty acid methyl esters (biodiesel) are less viscous than the oil and form the upper layer; the denser glycerol is drawn off, and the biodiesel is washed and dried. Advantages: it is made from renewable plant or waste cooking oil; it burns with lower emissions of carbon monoxide, unburnt hydrocarbons and particles and releases the CO2 that the plant absorbed (nearly carbon neutral); it is biodegradable and can be blended with petroleum diesel. Disadvantages: growing crops for fuel competes with food, it thickens or gels in cold weather, it has somewhat lower energy content, and oils with water or free fatty acids form soap with the catalyst and need pre-treatment.', null, '[{"point": "Oil (triglyceride) + 3 CH3OH -> 3 fatty acid methyl esters (biodiesel) + glycerol, with NaOH or KOH catalyst, about 60 degrees C; glycerol separated", "marks": 4}, {"point": "Advantages: renewable, lower CO, hydrocarbon and particulate emissions, nearly carbon neutral, biodegradable, can blend with diesel", "marks": 3}, {"point": "Disadvantage: needs land/ feedstock (food versus fuel), gels in cold weather, lower energy content, NOx may rise, free fatty acids/ water in feed cause soap", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case7', 5, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC7Q5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC7Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC7Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC7Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 8: Lead in drinking water
A public health laboratory measures lead in drinking water from an old supply pipe by flame atomic absorption spectrometry. Standard solutions give the following absorbances: 0 ug/L: 0.002; 10 ug/L: 0.052; 20 ug/L: 0.101; 40 ug/L: 0.201; 60 ug/L: 0.299. The water sample (preserved with nitric acid) gives an absorbance of 0.134, and the standard deviation of ten blank readings is 0.0008 absorbance units.

1. Explain how a flame atomic absorption spectrometer determines a metal. Why must a lamp containing lead be used for lead? (10 marks)', 'The liquid sample is drawn into a flame where the solvent evaporates, the dissolved salts are vaporised and then dissociated into free atoms; most of these atoms are in the ground state. Light from a hollow cathode lamp passes through the flame; ground-state lead atoms absorb light at their characteristic wavelength (about 283 nm), so the intensity reaching the detector falls. The monochromator isolates the line, and the absorbance A = log(I0 / I) is proportional to the concentration of atoms, in agreement with the Beer-Lambert law. Atoms absorb only very narrow wavelengths, so the source must emit exactly those lines: a hollow cathode lamp with a lead cathode does this, so the method is selective for lead and other elements in the sample do not interfere much.', null, '[{"point": "Sample aspirated into flame, solvent evaporates, compounds atomised to free ground-state atoms", "marks": 3}, {"point": "Atoms absorb light of their characteristic wavelength (lead 283.3 nm) from the source; the decrease in intensity is measured and absorbance A = log(I0/I) is proportional to concentration (Beer''s law)", "marks": 4}, {"point": "Hollow cathode lamp of the same element emits the sharp lines the atoms absorb, so only lead is measured and there is little interference", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: WHO, Chemical fact sheets: Lead (guideline value 10 ug/L = 0.01 mg/L, provisional) https://who.int/publications/m/item/chemical-fact-sheets--lead (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case8', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC8Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC8Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC8Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC8Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 8: Lead in drinking water
A public health laboratory measures lead in drinking water from an old supply pipe by flame atomic absorption spectrometry. Standard solutions give the following absorbances: 0 ug/L: 0.002; 10 ug/L: 0.052; 20 ug/L: 0.101; 40 ug/L: 0.201; 60 ug/L: 0.299. The water sample (preserved with nitric acid) gives an absorbance of 0.134, and the standard deviation of ten blank readings is 0.0008 absorbance units.

2. Calculate the equation of the calibration line (absorbance against concentration, least squares) and use it to find the lead concentration in the water sample. (10 marks)', 'Using least squares on the five points (x = 0, 10, 20, 40, 60 ug/L; y = 0.002, 0.052, 0.101, 0.201, 0.299): slope m = 0.00495 absorbance units per ug/L and intercept c = 0.0022. The calibration line is A = 0.00495 C + 0.0022. For the water sample, C = (0.134 - 0.0022) / 0.00495 = 26.6 ug/L (about 27 ug/L). The sample absorbance lies within the range of the standards (0 - 60 ug/L), where the plot is linear, so no extrapolation or dilution is needed.', null, '[{"point": "Least squares fit of A against C using the five points: slope about 0.00495 absorbance per ug/L, intercept about 0.0022", "marks": 4}, {"point": "Sample: C = (0.134 - 0.0022) / 0.00495 = about 26.6 ug/L", "marks": 4}, {"point": "Check that the sample lies within the calibration range (0-60) and the line is linear", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: WHO, Chemical fact sheets: Lead (guideline value 10 ug/L = 0.01 mg/L, provisional) https://who.int/publications/m/item/chemical-fact-sheets--lead (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case8', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC8Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC8Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC8Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC8Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 8: Lead in drinking water
A public health laboratory measures lead in drinking water from an old supply pipe by flame atomic absorption spectrometry. Standard solutions give the following absorbances: 0 ug/L: 0.002; 10 ug/L: 0.052; 20 ug/L: 0.101; 40 ug/L: 0.201; 60 ug/L: 0.299. The water sample (preserved with nitric acid) gives an absorbance of 0.134, and the standard deviation of ten blank readings is 0.0008 absorbance units.

3. Compare the result with the WHO guideline value for lead in drinking water and state what action the health authority should take. (10 marks)', 'The WHO guideline value for lead in drinking water is 10 ug/L (0.01 mg/L). The sample contains about 26.6 ug/L, roughly 2.7 times the guideline, so the water is not acceptable for continued drinking. Lead is a cumulative toxin, harmful to the nervous system and especially dangerous for infants, children and pregnant women. The authority should advise residents to flush the pipes before use and use an alternative safe supply, confirm the result by repeating the analysis (and checking a blank and a quality control standard), trace the source (old lead pipes, solder or brass fittings, and corrosive soft or acidic water that dissolves lead), replace the lead-bearing parts, adjust the water chemistry (raise the pH or add a corrosion inhibitor) and retest the water afterwards.', null, '[{"point": "WHO guideline value for lead = 10 ug/L (0.01 mg/L)", "marks": 3}, {"point": "26.6 ug/L is about 2.7 times the guideline value; the water is unsafe for long-term use, especially for infants, children and pregnant women (neurodevelopmental effects)", "marks": 3}, {"point": "Actions: stop using/ flush pipe, supply alternative water, find the source (old lead pipes/ solder/ fittings, corrosive water), replace pipes, corrosion control (raise pH), retest and confirm with duplicates", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: WHO, Chemical fact sheets: Lead (guideline value 10 ug/L = 0.01 mg/L, provisional) https://who.int/publications/m/item/chemical-fact-sheets--lead (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case8', 3, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC8Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC8Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC8Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC8Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 8: Lead in drinking water
A public health laboratory measures lead in drinking water from an old supply pipe by flame atomic absorption spectrometry. Standard solutions give the following absorbances: 0 ug/L: 0.002; 10 ug/L: 0.052; 20 ug/L: 0.101; 40 ug/L: 0.201; 60 ug/L: 0.299. The water sample (preserved with nitric acid) gives an absorbance of 0.134, and the standard deviation of ten blank readings is 0.0008 absorbance units.

4. State two interferences that can affect AAS determination of lead and how matrix effects can be corrected by the method of standard additions. (10 marks)', 'Interferences: (1) chemical interference, where some anions in the sample, such as phosphate or sulphate, form compounds that do not fully atomise in the flame and lower the signal; and (2) spectral or background interference, where molecular absorption or scattering by particles also reduces the transmitted light. They are reduced by adding a releasing agent, using a hotter flame and applying background correction (e.g. a deuterium lamp), or by matching the matrix of the standards to the sample. In the method of standard additions, equal volumes of the sample are spiked with increasing known amounts of lead and diluted to the same volume; absorbance is plotted against the concentration added, and the line is extrapolated back to zero absorbance. The negative intercept on the concentration axis equals the concentration in the sample. Because the standards are in the same matrix as the sample, matrix effects cancel out.', null, '[{"point": "Chemical interference: formation of thermally stable compounds (e.g. phosphate, sulphate) that do not atomise fully; ionisation; spectral/ background absorption by light scattering of particles, molecular absorption", "marks": 4}, {"point": "Remedies: releasing agents, hotter flame, background correction (deuterium lamp), matrix matching", "marks": 2}, {"point": "Standard additions: equal portions of sample spiked with increasing known amounts of lead, plot absorbance against added concentration, extrapolate to the x-intercept to get the sample concentration; compensates for matrix effects", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: WHO, Chemical fact sheets: Lead (guideline value 10 ug/L = 0.01 mg/L, provisional) https://who.int/publications/m/item/chemical-fact-sheets--lead (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case8', 4, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC8Q4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC8Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC8Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC8Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 8: Lead in drinking water
A public health laboratory measures lead in drinking water from an old supply pipe by flame atomic absorption spectrometry. Standard solutions give the following absorbances: 0 ug/L: 0.002; 10 ug/L: 0.052; 20 ug/L: 0.101; 40 ug/L: 0.201; 60 ug/L: 0.299. The water sample (preserved with nitric acid) gives an absorbance of 0.134, and the standard deviation of ten blank readings is 0.0008 absorbance units.

5. Calculate the limit of detection (3 x standard deviation of the blank / slope) of this method, and state how the water sample should be collected and preserved. (10 marks)', 'LOD = 3 x s(blank) / slope = 3 x 0.0008 / 0.00495 = 0.48 ug/L, well below the WHO guideline of 10 ug/L, so the method is sensitive enough for the purpose. Sampling: use clean polyethylene or polypropylene bottles that have been washed with dilute nitric acid and rinsed with distilled water; rinse the bottle with the sample, fill it completely, and record where, when and how the sample was taken (for example first draw after standing overnight or after flushing, as the aim of the test requires). Preservation: add nitric acid to bring the pH below 2 so that lead stays dissolved and does not adsorb onto the bottle walls or precipitate as hydroxide or carbonate; keep the sample cool, label it and analyse within the recommended time.', null, '[{"point": "LOD = 3 x 0.0008 / 0.00495 = 0.48 ug/L", "marks": 4}, {"point": "Collection: clean acid-washed polyethylene or polypropylene bottles, rinse with the water, fill completely; take first-draw and flushed samples as required", "marks": 3}, {"point": "Preservation: acidify with nitric acid to pH below 2 to stop metal adsorbing to walls and precipitating, store cool and analyse promptly; label and record", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: WHO, Chemical fact sheets: Lead (guideline value 10 ug/L = 0.01 mg/L, provisional) https://who.int/publications/m/item/chemical-fact-sheets--lead (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case8', 5, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC8Q5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC8Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC8Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC8Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 9: Cooking fuels and petrol
A town is replacing wood and kerosene with liquefied petroleum gas (LPG, mainly propane, C3H8, and butane, C4H10) for cooking. The same town has heavy traffic of petrol vehicles. A chemist is asked to explain the combustion chemistry and its environmental effects. (C = 12.01, H = 1.008, O = 16.00, air contains 21% oxygen by volume)

1. Define calorific value of a fuel. Why is LPG a better cooking fuel than wood? (10 marks)', 'The calorific value of a fuel is the amount of heat produced by the complete combustion of a unit mass (or unit volume) of the fuel, expressed in kJ per kg (or kJ per m3). LPG has a calorific value of about 46-50 MJ/kg, whereas dry wood has only about 15-20 MJ/kg. LPG burns with a clean blue flame, leaving no ash and very little smoke or particulate matter; the flame can be controlled easily, and it needs no time to light. Wood burning in poorly ventilated kitchens gives smoke, carbon monoxide and fine particles that cause respiratory disease, and wood collection contributes to deforestation. LPG is still a fossil fuel and produces carbon dioxide, but it is much less harmful indoors.', null, '[{"point": "Calorific value: heat released on complete combustion of a unit mass (or volume) of the fuel (kJ/kg)", "marks": 3}, {"point": "LPG: high calorific value (about 46-50 MJ/kg versus about 15-20 MJ/kg for dry wood), burns cleanly without smoke or ash, easy to control, no particulate", "marks": 4}, {"point": "Wood: smoke, CO, particulates (indoor air pollution), deforestation; LPG still a fossil fuel releasing CO2 but less per unit of heat", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case9', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC9Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC9Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC9Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC9Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 9: Cooking fuels and petrol
A town is replacing wood and kerosene with liquefied petroleum gas (LPG, mainly propane, C3H8, and butane, C4H10) for cooking. The same town has heavy traffic of petrol vehicles. A chemist is asked to explain the combustion chemistry and its environmental effects. (C = 12.01, H = 1.008, O = 16.00, air contains 21% oxygen by volume)

2. Write the balanced equation for the complete combustion of propane. Calculate (i) the volume of air needed to burn 1.0 m3 of propane gas (at the same temperature and pressure) and (ii) the mass of CO2 produced per kilogram of propane burnt. (C3H8 = 44.10) (10 marks)', 'Complete combustion: C3H8 + 5O2 -> 3CO2 + 4H2O. (i) By Avogadro''s law gas volumes are in the ratio of moles, so 1.0 m3 of propane needs 5.0 m3 of oxygen. Air contains 21% oxygen, so the volume of air = 5.0 / 0.21 = 23.8 m3. (ii) 1000 g of propane = 1000 / 44.10 = 22.68 mol. One mole of propane gives 3 mol of CO2, so CO2 = 68.03 mol; mass = 68.03 x 44.01 = 2994 g, about 3.0 kg of CO2 per kg of propane (CO2 mass = 3 x 44.01 / 44.10 = 2.99 kg).', null, '[{"point": "C3H8 + 5O2 -> 3CO2 + 4H2O", "marks": 2}, {"point": "(i) 5 volumes of O2 per volume of propane; air = 5 / 0.21 = 23.8 m3 of air per m3 of propane", "marks": 4}, {"point": "(ii) 1 kg = 22.7 mol; CO2 = 3 x 22.7 = 68.0 mol x 44.01 = 2.99 kg (about 3.0 kg of CO2 per kg propane)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case9', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC9Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC9Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC9Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC9Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 9: Cooking fuels and petrol
A town is replacing wood and kerosene with liquefied petroleum gas (LPG, mainly propane, C3H8, and butane, C4H10) for cooking. The same town has heavy traffic of petrol vehicles. A chemist is asked to explain the combustion chemistry and its environmental effects. (C = 12.01, H = 1.008, O = 16.00, air contains 21% oxygen by volume)

3. What happens if LPG is burned in a room with a limited supply of air? Explain the danger and the signs of the problem. (10 marks)', 'With limited air the combustion is incomplete and gives carbon monoxide and carbon (soot) in place of carbon dioxide, e.g. 2C3H8 + 7O2 -> 6CO + 8H2O, or C3H8 + 2O2 -> 3C + 4H2O (with less heat). Carbon monoxide is colourless, odourless and very poisonous: it combines with the haemoglobin of the blood about 200 times more strongly than oxygen, forming carboxyhaemoglobin, so tissues are starved of oxygen, causing headache, dizziness, collapse and death. Warning signs include a yellow, smoky flame and soot deposits on utensils. Precautions: good ventilation, correct air adjustment of burners, not using gas stoves for heating closed rooms, and a CO alarm. (A strong odorant is added to LPG so that leaks are noticed; if a leak is suspected, close the regulator, open windows and avoid flames and electrical switches.)', null, '[{"point": "Incomplete combustion: CO (2C3H8 + 7O2 -> 6CO + 8H2O) and carbon (soot) form instead of CO2", "marks": 4}, {"point": "CO is colourless and odourless, binds haemoglobin about 200 times more strongly than O2 forming carboxyhaemoglobin, causing headache, dizziness, unconsciousness and death", "marks": 3}, {"point": "Signs: yellow, sooty flame, soot on pots; precautions: ventilation, correct burner air adjustment, CO alarms; gas leaks need a odourant and no flame/ switches", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case9', 3, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC9Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC9Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC9Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC9Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 9: Cooking fuels and petrol
A town is replacing wood and kerosene with liquefied petroleum gas (LPG, mainly propane, C3H8, and butane, C4H10) for cooking. The same town has heavy traffic of petrol vehicles. A chemist is asked to explain the combustion chemistry and its environmental effects. (C = 12.01, H = 1.008, O = 16.00, air contains 21% oxygen by volume)

4. Explain what is meant by the octane number of petrol and by knocking. Describe how a catalytic converter reduces pollutants from petrol engine exhaust. (10 marks)', 'Knocking is the violent, premature self-ignition of part of the fuel-air mixture in the cylinder, giving a metallic noise and loss of power. The octane number is a scale of resistance to knocking: iso-octane (2,2,4-trimethylpentane) is assigned 100 and n-heptane 0; a petrol with octane number 92 behaves like a mixture of 92% iso-octane and 8% n-heptane. Branched-chain alkanes, aromatic compounds and ethanol raise the octane number. A catalytic converter in the exhaust contains platinum, palladium and rhodium on a ceramic honeycomb. It oxidises carbon monoxide and unburnt hydrocarbons to carbon dioxide and water (2CO + O2 -> 2CO2) and reduces nitrogen oxides to nitrogen (2CO + 2NO -> 2CO2 + N2). It is poisoned by lead, so unleaded petrol must be used.', null, '[{"point": "Octane number: measure of resistance to knocking (premature auto-ignition) in an engine; defined by a mixture of iso-octane (100) and n-heptane (0); branched alkanes/ aromatics/ ethanol have high values", "marks": 4}, {"point": "Catalytic converter: platinum/ palladium/ rhodium on a honeycomb; oxidises CO and unburnt hydrocarbons to CO2 and H2O; reduces NOx to N2", "marks": 4}, {"point": "Example equations: 2CO + 2NO -> 2CO2 + N2; leaded petrol must not be used as lead poisons the catalyst", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case9', 4, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC9Q4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC9Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC9Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC9Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 9: Cooking fuels and petrol
A town is replacing wood and kerosene with liquefied petroleum gas (LPG, mainly propane, C3H8, and butane, C4H10) for cooking. The same town has heavy traffic of petrol vehicles. A chemist is asked to explain the combustion chemistry and its environmental effects. (C = 12.01, H = 1.008, O = 16.00, air contains 21% oxygen by volume)

5. Suggest two ways in which the town could reduce pollution from petrol vehicles and discuss one advantage and one limitation of blending ethanol with petrol. (10 marks)', 'Pollution from petrol vehicles can be reduced by enforcing emission standards with regular testing of vehicles, by improving public transport and traffic management, by using unleaded fuel with catalytic converters, and by promoting electric vehicles charged from renewable electricity. Blending ethanol with petrol has the advantages that ethanol is renewable (made by fermentation of sugars or starch), has a high octane number, contains oxygen and so burns more completely with less carbon monoxide. Limitations: ethanol has about two-thirds of the energy per litre of petrol, so fuel consumption rises; it absorbs water from the air and can separate; at high blends it can corrode some metals and damage rubber and plastic parts; and growing crops for fuel competes with food production.', null, '[{"point": "Two ways: emission standards and regular testing, public transport, electric vehicles (hydroelectric power), cleaner/ unleaded fuel, traffic management/ non-motorised transport", "marks": 4}, {"point": "Ethanol blend advantages: renewable, raises octane number, more complete combustion, lower CO", "marks": 3}, {"point": "Limitations: lower energy content (about two-thirds of petrol per volume), absorbs water, corrodes some materials, feedstock competes with food", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case9', 5, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC9Q5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC9Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC9Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC9Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 10: Treatment of metal-bearing industrial wastewater
A small metal-finishing workshop produces acidic wastewater containing dissolved copper(II) and zinc(II) ions and chromium(VI) (as dichromate). The workshop needs to treat 100 L batches before discharge. The wastewater contains 52 mg/L of chromium as Cr(VI). Data: Ksp of Cu(OH)2 = 2.2 x 10^-20 and Ksp of Zn(OH)2 = 3.0 x 10^-17 at 25 degrees C. (Cr = 52.0, FeSO4.7H2O = 278.0)

1. Outline the main steps in a chemical treatment plant for this wastewater and state the purpose of each step. (10 marks)', '(1) Screening and equalisation tank: removes large solids and evens out flow and concentration. (2) Chromium reduction: at about pH 2-3 the toxic, mobile chromium(VI) is reduced to chromium(III) by a reducing agent (iron(II) sulphate or sodium metabisulphite). (3) Neutralisation and precipitation: lime or sodium hydroxide raises the pH, so that Cr(III), Cu(II) and Zn(II) precipitate as insoluble hydroxides. (4) Coagulation and flocculation (with alum, ferric salts or a polymer) make the fine precipitate settle in a clarifier, and filtration removes the remainder. (5) The final pH is adjusted to the permitted range before discharge. (6) The sludge is thickened, dewatered and disposed of as hazardous waste, and the effluent is tested regularly.', null, '[{"point": "Equalisation/ screening to even out flow and composition", "marks": 2}, {"point": "Reduction of Cr(VI) to Cr(III) at acidic pH; then neutralisation/ pH adjustment with lime or NaOH to precipitate metal hydroxides", "marks": 4}, {"point": "Coagulation/ flocculation and sedimentation (or filtration) to remove the sludge; final pH correction to 6.5-8.5 before discharge", "marks": 2}, {"point": "Sludge dewatering and safe disposal; monitoring of the effluent", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case10', 1, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC10Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC10Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC10Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC10Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 10: Treatment of metal-bearing industrial wastewater
A small metal-finishing workshop produces acidic wastewater containing dissolved copper(II) and zinc(II) ions and chromium(VI) (as dichromate). The workshop needs to treat 100 L batches before discharge. The wastewater contains 52 mg/L of chromium as Cr(VI). Data: Ksp of Cu(OH)2 = 2.2 x 10^-20 and Ksp of Zn(OH)2 = 3.0 x 10^-17 at 25 degrees C. (Cr = 52.0, FeSO4.7H2O = 278.0)

2. Calculate the pH at which [Cu2+] is reduced to 1.0 x 10^-6 M by precipitation as Cu(OH)2, and the pH needed to reduce [Zn2+] to the same level. Which metal needs the higher pH, and what does this show? (10 marks)', 'For Cu(OH)2 <-> Cu2+ + 2OH-, Ksp = [Cu2+][OH-]^2. For [Cu2+] = 1.0 x 10^-6 M: [OH-]^2 = 2.2 x 10^-20 / 1.0 x 10^-6 = 2.2 x 10^-14, so [OH-] = 1.48 x 10^-7 M; pOH = 6.83; pH = 14.00 - 6.83 = 7.17. For Zn(OH)2: [OH-]^2 = 3.0 x 10^-17 / 1.0 x 10^-6 = 3.0 x 10^-11; [OH-] = 5.48 x 10^-6 M; pOH = 5.26; pH = 8.74. Zinc needs the higher pH (about 8.7 against 7.2 for copper). Different metals precipitate at different pH values, so the final pH is controlled at about 9 to remove both metals; the pH must not be raised too far, because zinc hydroxide is amphoteric and redissolves as zincate in strongly alkaline solution.', null, '[{"point": "Cu(OH)2: [OH-]^2 = Ksp / [Cu2+] = 2.2 x 10^-20 / 10^-6 = 2.2 x 10^-14; [OH-] = 1.5 x 10^-7 M; pOH 6.83; pH 7.17", "marks": 4}, {"point": "Zn(OH)2: [OH-]^2 = 3.0 x 10^-17 / 10^-6 = 3.0 x 10^-11; [OH-] = 5.5 x 10^-6 M; pOH 5.26; pH 8.74", "marks": 4}, {"point": "Zinc needs the higher pH; so metals precipitate at different pH values and a pH of about 9 removes both (but amphoteric zinc re-dissolves at very high pH)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case10', 2, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC10Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC10Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC10Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC10Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 10: Treatment of metal-bearing industrial wastewater
A small metal-finishing workshop produces acidic wastewater containing dissolved copper(II) and zinc(II) ions and chromium(VI) (as dichromate). The workshop needs to treat 100 L batches before discharge. The wastewater contains 52 mg/L of chromium as Cr(VI). Data: Ksp of Cu(OH)2 = 2.2 x 10^-20 and Ksp of Zn(OH)2 = 3.0 x 10^-17 at 25 degrees C. (Cr = 52.0, FeSO4.7H2O = 278.0)

3. In the chromium reduction step, iron(II) sulphate is used: Cr2O7^2- + 6Fe2+ + 14H+ -> 2Cr3+ + 6Fe3+ + 7H2O. Calculate the minimum mass of FeSO4.7H2O needed to reduce all the Cr(VI) in a 100 L batch. (10 marks)', 'Mass of chromium in the batch = 52 mg/L x 100 L = 5200 mg = 5.20 g; moles of Cr = 5.20 / 52.0 = 0.100 mol. The equation shows that one dichromate ion (containing 2 Cr) is reduced by 6 Fe2+, i.e. 3 mol of Fe2+ per mole of chromium. Moles of Fe2+ needed = 3 x 0.100 = 0.300 mol. Mass of FeSO4.7H2O = 0.300 x 278.0 = 83.4 g. In practice a 10-20% excess is added to ensure complete reduction, and the reaction is carried out at pH below 3 for speed. The resulting Cr3+ and Fe3+ precipitate as hydroxides in the neutralisation step.', null, '[{"point": "Cr(VI) = 52 mg/L x 100 L = 5200 mg = 5.2 g = 0.100 mol Cr", "marks": 3}, {"point": "1 Cr2O7^2- (2 Cr) reacts with 6 Fe2+, so 3 mol Fe2+ per mol Cr = 0.300 mol Fe2+", "marks": 3}, {"point": "Mass FeSO4.7H2O = 0.300 x 278.0 = 83.4 g (a practical excess of 10-20% is used)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case10', 3, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC10Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC10Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC10Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC10Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 10: Treatment of metal-bearing industrial wastewater
A small metal-finishing workshop produces acidic wastewater containing dissolved copper(II) and zinc(II) ions and chromium(VI) (as dichromate). The workshop needs to treat 100 L batches before discharge. The wastewater contains 52 mg/L of chromium as Cr(VI). Data: Ksp of Cu(OH)2 = 2.2 x 10^-20 and Ksp of Zn(OH)2 = 3.0 x 10^-17 at 25 degrees C. (Cr = 52.0, FeSO4.7H2O = 278.0)

4. Why is reduction of Cr(VI) to Cr(III) necessary before precipitation? Explain with reference to the toxicity and chemistry of the two oxidation states. (10 marks)', 'Chromium(VI) exists as chromate or dichromate ions, which are soluble over the whole pH range, so they are not removed by adding lime or sodium hydroxide. They are strongly oxidising, toxic, corrosive to skin and are carcinogenic, and they pass easily into soil and water. Chromium(III) is far less toxic (it is an essential trace nutrient in tiny amounts) and forms the very insoluble hydroxide Cr(OH)3 at about pH 8-9. Therefore Cr(VI) is first reduced to Cr(III) under acid conditions and then precipitated by raising the pH; the chromium is collected in the sludge.', null, '[{"point": "Cr(VI) (chromate/ dichromate) is soluble at all pH, highly toxic, carcinogenic and a strong oxidiser; it does not precipitate as hydroxide", "marks": 5}, {"point": "Cr(III) is much less toxic and forms insoluble Cr(OH)3 near pH 8-9, so it can be removed in the sludge", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case10', 4, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC10Q4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC10Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC10Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC10Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 10: Treatment of metal-bearing industrial wastewater
A small metal-finishing workshop produces acidic wastewater containing dissolved copper(II) and zinc(II) ions and chromium(VI) (as dichromate). The workshop needs to treat 100 L batches before discharge. The wastewater contains 52 mg/L of chromium as Cr(VI). Data: Ksp of Cu(OH)2 = 2.2 x 10^-20 and Ksp of Zn(OH)2 = 3.0 x 10^-17 at 25 degrees C. (Cr = 52.0, FeSO4.7H2O = 278.0)

5. Which parameters should the workshop monitor in the treated effluent and how should the sludge be handled? Give reasons. (10 marks)', 'The treated effluent should be tested for pH (must be in the permitted range, about 6.5-8.5), total suspended solids, dissolved copper, zinc, total chromium and hexavalent chromium (with a very low limit), chemical oxygen demand and oil and grease, and compared with the discharge limits set by the regulator; results are recorded and tests repeated regularly, using calibrated instruments and quality control samples. The sludge consists of metal hydroxides and is hazardous waste because the metals could redissolve or leach in acid conditions. It is thickened and dewatered (e.g. in a filter press) to reduce volume, stored in sealed, labelled containers, and disposed of through an authorised hazardous waste facility or a lined secure landfill, not dumped with household waste; workers should wear gloves, goggles and protective clothing.', null, '[{"point": "Parameters: pH, total suspended solids, Cu, Zn, total Cr and Cr(VI), COD/ BOD, oils, temperature, conductivity; compare with discharge limits; frequency and recorded results", "marks": 5}, {"point": "Sludge: contains toxic metal hydroxides; thicken and dewater (filter press), store in lined sealed containers, dispose through an authorised hazardous waste route/ secure landfill; do not mix with household waste; worker protection", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'chemistry'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Chemistry): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-chemnew2-case10', 5, null, null, (select id from public.specialisations where code = 'chemistry'), null)
  returning id
)
insert into me_q select 'NC10Q5', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC10Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC10Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC10Q5';
commit;

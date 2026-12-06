-- ME Paper III (Technical, Automobile Engineering): new questions, batch 2: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'automobile-engineering', 'Automobile Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'automobile-engineering') is null then raise exception 'unknown specialisation automobile-engineering'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A driver of a hilly-road passenger car complains that the brakes become weak after a long descent.

a) What is brake fade and what causes it? (2.5 marks)', 'a) Brake fade is the temporary loss of braking power when the brakes become too hot. Long braking on a descent turns the vehicle''s energy into heat; the friction material then gives off gases and loses its grip, brake drums expand away from the shoes, and old brake fluid that has absorbed moisture can boil, forming vapour that is compressible, so the pedal feels soft and travels far.', null, '[{"point": "Brake fade = loss of braking effect (longer pedal, less retardation) when brakes get very hot (1)", "marks": 1}, {"point": "Causes: continuous braking overheats pads/ linings and drums or discs; friction material loses grip; fluid boils and vapour makes pedal spongy; drum expansion (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns1', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS1a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A driver of a hilly-road passenger car complains that the brakes become weak after a long descent.

b) State four practices that prevent brake fade on long descents. (2.5 marks)', 'b) Select a low gear before the descent so that the engine holds the speed; apply the brakes firmly for short periods and then release so they can cool instead of dragging them continuously; replace brake fluid at the interval in the manual (moisture lowers its boiling point) and keep pads, discs and drums in good condition; never coast in neutral or with the engine off, and stop at a safe place to let the brakes cool if a burning smell or a soft pedal appears.', null, '[{"point": "Use a low gear and engine braking (1)", "marks": 1}, {"point": "Brake in short firm intervals rather than continuous light pressure (0.5)", "marks": 0.5}, {"point": "Keep the fluid fresh and correct grade, and linings in good condition (0.5)", "marks": 0.5}, {"point": "Do not coast in neutral; keep a safe speed and gap; stop to cool if smell/ weak pedal (0.5)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns1', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS1b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A manual-transmission car is brought to the workshop with a slipping clutch.

a) Write three symptoms that show that the clutch is slipping. (2 marks)', 'a) The engine revs rise but the car does not accelerate in proportion, mainly when climbing or carrying load; a smell of burning friction material and loss of pulling power in high gears; poor acceleration with a rise in fuel use, and often the pedal has lost its free play.', null, '[{"point": "Engine speed rises without matching rise in road speed, especially under load or uphill (1)", "marks": 1}, {"point": "Burning smell/ loss of power in higher gears (0.5)", "marks": 0.5}, {"point": "Poor acceleration or higher fuel use; pedal high with no free play (0.5)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns2', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS2a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A manual-transmission car is brought to the workshop with a slipping clutch.

b) Give four possible causes and the corrective action for each. (3 marks)', 'b) 1) Worn friction lining: fit a new clutch disc, pressure plate and release bearing. 2) Oil or grease on the lining from a leaking engine rear main seal or gearbox input seal: cure the leak and renew the disc. 3) Too little pedal free play (cable stretched or wrongly adjusted) which keeps the release bearing touching the fingers: adjust the cable or check the hydraulic system. 4) Weak diaphragm spring or glazed or warped flywheel: renew the pressure plate and resurface or replace the flywheel.', null, '[{"point": "Worn clutch plate - replace the clutch kit (0.75)", "marks": 0.75}, {"point": "Oil/ grease on the facing (leaking crankshaft rear seal or gearbox seal) - repair the leak and replace the plate (0.75)", "marks": 0.75}, {"point": "No free play (wrong adjustment/ stretched cable) - adjust the pedal free play (0.75)", "marks": 0.75}, {"point": "Weak pressure plate spring or warped/ glazed flywheel - replace/ resurface (0.75)", "marks": 0.75}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns2', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS2b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The sidewall of a car tyre is marked 205/55 R16 91V.

a) Explain the meaning of each marking. (3 marks)', 'a) 205 is the width of the tyre section in millimetres; 55 is the aspect ratio, the sidewall height as a percentage of the width; R shows radial construction and 16 is the rim diameter in inches; 91 is the load index (the maximum load each tyre can carry, from a table) and V is the speed symbol (maximum speed 240 km/h).', null, '[{"point": "205 = section width in mm; 55 = aspect ratio (height is 55 % of the width) (1)", "marks": 1}, {"point": "R = radial construction; 16 = rim diameter in inches (1)", "marks": 1}, {"point": "91 = load index; V = speed rating (up to 240 km/h) (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns3', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS3a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The sidewall of a car tyre is marked 205/55 R16 91V.

b) Calculate the overall diameter of the tyre in mm (1 inch = 25.4 mm). (2 marks)', 'b) Sidewall height = 0.55 x 205 = 112.75 mm. Rim diameter = 16 x 25.4 = 406.4 mm. Overall diameter = 406.4 + 2 x 112.75 = 631.9 mm, i.e. about 632 mm.', null, '[{"point": "Sidewall height = 0.55 x 205 = 112.75 mm (1)", "marks": 1}, {"point": "Overall diameter = 2 x 112.75 + 16 x 25.4 = 631.9 mm (about 632 mm) (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns3', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS3b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Wheel alignment angles control the tyre wear and steering feel of a vehicle.

a) Define camber, caster and toe. (3 marks)', 'a) Camber is the inward or outward tilt of the top of the wheel when seen from the front. Caster is the forward or backward tilt of the steering axis (king-pin line) seen from the side; positive caster gives straight-line stability and steering return. Toe is the amount by which the fronts of the wheels point towards each other (toe-in) or away (toe-out), compared with the rear edges.', null, '[{"point": "Camber: tilt of the wheel in or out when seen from the front (1)", "marks": 1}, {"point": "Caster: forward/ backward tilt of the steering axis seen from the side (1)", "marks": 1}, {"point": "Toe: difference in the distance between the front and the rear of the wheels seen from above (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns4', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS4a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Wheel alignment angles control the tyre wear and steering feel of a vehicle.

b) State the tyre wear pattern caused by wrong toe and by wrong camber. (2 marks)', 'b) Incorrect toe drags the tyre sideways and produces a feathered (saw-tooth) wear across the tread. Excess camber loads one edge, giving wear on the inner shoulder for too much negative camber or on the outer shoulder for too much positive camber.', null, '[{"point": "Wrong toe: feathered edges across the tread, wear on both shoulders (1)", "marks": 1}, {"point": "Wrong camber: wear on one shoulder only (inner for negative, outer for positive) (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns4', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS4b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A car battery is tested in the workshop with a hydrometer and a voltmeter.

a) What does the specific gravity of the electrolyte show? Give the usual reading of a fully charged lead-acid cell. (2 marks)', 'a) The specific gravity of the sulphuric acid solution tells the state of charge: while the battery discharges, sulphate leaves the electrolyte and the density falls towards that of water. A fully charged cell reads roughly 1.25 to 1.28 (about 1.265 is typical for a new battery at 25 C), and a reading near 1.20 or lower means the cell is poorly charged. All cells should be within about 0.05 of each other.', null, '[{"point": "Shows state of charge: acid becomes denser when charged, water-like when discharged (1)", "marks": 1}, {"point": "Fully charged about 1.250 - 1.280 (about 1.265 typical); below about 1.200 needs charging (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns5', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS5a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A car battery is tested in the workshop with a hydrometer and a voltmeter.

b) List three routine maintenance steps for a battery with removable caps. (3 marks)', 'b) Check the electrolyte level and top up only with distilled water so the plates remain covered; clean the terminals and clamps to remove white or green deposits, tighten them and coat with petroleum jelly; keep the top surface clean and dry and the battery firmly clamped to avoid vibration damage; and check the charging voltage and specific gravity at the service interval, without allowing the battery to stay discharged.', null, '[{"point": "Keep electrolyte above the plates; top up only with distilled water (1)", "marks": 1}, {"point": "Clean terminals and apply grease; keep tight and the top clean and dry (1)", "marks": 1}, {"point": "Check hold-down clamp, charging voltage and test regularly; avoid deep discharge (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns5', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS5b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS5b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The battery warning light of a car stays on while the engine is running.

a) What is the function of an alternator and its voltage regulator? (2 marks)', 'a) The alternator is driven by the engine belt and produces alternating current in the stator, which diodes rectify to DC for the electrical loads and for charging the battery. The regulator controls the field current so that the system voltage stays nearly constant, about 13.8 to 14.5 V, whatever the engine speed or load.', null, '[{"point": "Alternator converts engine mechanical energy to electrical energy (AC rectified to DC) to power loads and charge battery (1)", "marks": 1}, {"point": "Regulator keeps output voltage nearly constant (about 13.8-14.5 V) at all speeds (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns6', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS6a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS6a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS6a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS6a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The battery warning light of a car stays on while the engine is running.

b) List four checks you would make to find the fault. (3 marks)', 'b) First look at the drive belt for looseness, glazing or breakage. Then inspect the battery terminals, the charging cable, fuses and earth leads for looseness or corrosion. Measure the voltage at the battery with the engine at fast idle: below about 13 V indicates no charging, and a value above about 15 V indicates a faulty regulator. Finally test the alternator output on a bench or with a tester, and check the rectifier diodes, brushes and regulator.', null, '[{"point": "Belt condition and tension (0.75)", "marks": 0.75}, {"point": "Battery terminals and wiring/ fuses/ earth connections (0.75)", "marks": 0.75}, {"point": "Measure battery voltage with engine running (should be about 13.8-14.5 V) (0.75)", "marks": 0.75}, {"point": "Test alternator output, diodes and regulator/ brushes (0.75)", "marks": 0.75}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns6', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS6b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS6b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS6b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS6b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A petrol car does not crank when the key is turned to the START position.

a) Name the main parts of a starting system and state the function of the solenoid. (2 marks)', 'a) The starting system consists of the battery, ignition switch, starter relay or neutral/clutch safety switch, the solenoid, the starter motor with its pinion drive (bendix or overrunning clutch) and the ring gear on the flywheel. The solenoid acts as a heavy-duty switch that connects the battery to the motor and, at the same time, moves the pinion forward to mesh with the ring gear.', null, '[{"point": "Parts: battery, ignition switch, starter relay/ solenoid, starter motor with pinion, flywheel ring gear (1)", "marks": 1}, {"point": "Solenoid closes the heavy current circuit and pushes the pinion into mesh with the ring gear (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns7', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS7a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS7a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS7a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS7a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A petrol car does not crank when the key is turned to the START position.

b) Describe a step-by-step test to find why there is no cranking. (3 marks)', 'b) Switch on the headlights: if they dim strongly or go out, the battery is flat or the terminals loose, so charge the battery and clean and tighten the terminals and earth strap. If the lights stay bright, turn the key and listen: no click means a problem in the control circuit (ignition switch, neutral or clutch safety switch, relay, fuse); a click only means the solenoid contacts or the motor are faulty. Measure the voltage at the solenoid terminal and the voltage drop across the cables, and finally remove and bench-test the starter for worn brushes or a bad armature.', null, '[{"point": "Check battery charge, terminals and earth, headlight brightness test (1)", "marks": 1}, {"point": "Listen for solenoid click; check safety switch (neutral/ clutch) and relay/ fuse (1)", "marks": 1}, {"point": "Check voltage at the solenoid and the voltage drop; bench-test starter (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns7', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS7b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS7b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS7b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS7b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A turbocharged diesel engine is fitted to a light truck.

a) Explain how a turbocharger increases the power of an engine. (2.5 marks)', 'a) Hot exhaust gas spins a turbine wheel, which is joined by a shaft to a compressor wheel in the intake. The compressor forces more air into the cylinders at a higher pressure and density, so a greater mass of air is available and more fuel can be injected and burnt each cycle, which increases the power from the same engine size. An intercooler cools the compressed air to raise its density further.', null, '[{"point": "Exhaust gas drives a turbine on a shaft that drives a compressor (1)", "marks": 1}, {"point": "Compressor raises the pressure and density of intake air, so more air and more fuel can be burnt per cycle (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns8', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS8a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS8a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS8a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS8a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A turbocharged diesel engine is fitted to a light truck.

b) State four precautions the driver should follow to protect the turbocharger. (2.5 marks)', 'b) Allow the engine to idle for a short time before switching off after heavy work, so oil keeps flowing while the turbine cools; avoid high revs straight after a cold start; use the specified oil and change oil and the filter on time because the turbo bearings depend on clean oil; keep the air cleaner in good condition so that dust does not erode the compressor; and have oil leaks, whistling or blue smoke checked at once.', null, '[{"point": "Let the engine idle for about a minute or two before shutdown after a hard run (0.75)", "marks": 0.75}, {"point": "Do not rev the engine immediately after a cold start (0.5)", "marks": 0.5}, {"point": "Use correct oil and change oil and filter on time; keep the air filter clean (0.75)", "marks": 0.75}, {"point": "Check for oil/ air leaks and unusual whistling noise early (0.5)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns8', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS8b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS8b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS8b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS8b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A diesel truck has been fitted with a common rail direct injection (CRDI) system.

a) Name the main parts of a common rail system and explain the function of the rail. (2.5 marks)', 'a) The system has a lift (low pressure) pump, filter, high-pressure pump, the common rail with a pressure sensor and pressure control valve, solenoid or piezo injectors, and the ECU with its sensors. The rail is a thick-walled pipe that stores fuel at high pressure and smooths the pulses of the pump, so the pressure at each injector is the same and independent of engine speed.', null, '[{"point": "Parts: low pressure pump, high pressure pump, common rail, injectors, ECU with sensors (1.5)", "marks": 1.5}, {"point": "Rail stores fuel at very high pressure and acts as accumulator so every injector gets the same pressure (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns9', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS9a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS9a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS9a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS9a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A diesel truck has been fitted with a common rail direct injection (CRDI) system.

b) State three advantages of common rail compared with a mechanical in-line pump system. (2.5 marks)', 'b) Pressure is generated independently of the engine speed, so atomisation is fine even at low speed; the ECU can inject several times in one cycle (pilot, main and post injections), which lowers combustion noise and reduces NOx and soot; and the timing and quantity are controlled electronically, giving better economy, more torque and easier compliance with emission norms.', null, '[{"point": "Injection pressure independent of engine speed and load, very high pressure gives fine atomisation (1)", "marks": 1}, {"point": "Multiple injections per cycle (pilot, main, post) reduce noise and emissions (1)", "marks": 1}, {"point": "Better fuel economy and power, flexible timing under ECU control (0.5)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns9', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS9b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS9b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS9b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS9b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A petrol car with a catalytic converter and an oxygen (lambda) sensor shows the check-engine light.

a) What is the function of the oxygen sensor and what air-fuel ratio does the ECU try to maintain? (2.5 marks)', 'a) The oxygen sensor in the exhaust measures the oxygen left after combustion and signals the ECU whether the mixture is rich or lean. The ECU then trims the injector pulse in a closed loop to keep the air-fuel ratio at the stoichiometric value of about 14.7 : 1 by mass (lambda = 1), which is where the three-way catalyst works best.', null, '[{"point": "Sensor measures oxygen in the exhaust and sends a signal to the ECU to correct fuel quantity (closed loop) (1.5)", "marks": 1.5}, {"point": "Stoichiometric ratio about 14.7:1 (lambda = 1) (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns10', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS10a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS10a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS10a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS10a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A petrol car with a catalytic converter and an oxygen (lambda) sensor shows the check-engine light.

b) Give four causes that can destroy or reduce the efficiency of a catalytic converter. (2.5 marks)', 'b) Leaded petrol or contaminants such as oil, silicon (from coolant or sealants) and phosphorus coat the catalyst and poison it; misfiring or a continuously rich mixture sends unburnt fuel to the converter, which burns there and melts the ceramic; a blow from road debris can crack the monolith; and coolant entering the exhaust through a failed head gasket also fouls it.', null, '[{"point": "Leaded fuel/ poisoning by silicon, phosphorus or oil additives (0.75)", "marks": 0.75}, {"point": "Overheating due to misfire and rich mixture (0.75)", "marks": 0.75}, {"point": "Physical damage or blockage (0.5)", "marks": 0.5}, {"point": "Coolant entering the exhaust (head gasket leak) (0.5)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns10', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS10b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS10b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS10b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS10b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'An electric vehicle uses regenerative braking.

a) Explain how regenerative braking works and state one benefit and one limitation. (3 marks)', 'a) When the driver releases the accelerator or presses the brake pedal, the control unit makes the traction motor work as a generator. The wheels turn the motor, the motor resists with a braking torque, and the electrical energy produced is sent through the inverter to charge the battery. The benefit is that part of the braking energy is recovered, increasing range, and the friction brakes wear less; this is especially useful on descents. The limitation is that the effect is weaker when the battery is almost full or cold, at very low speed, and it cannot give the full stopping force, so friction brakes are still needed.', null, '[{"point": "Motor acts as a generator when the driver lifts off or brakes; converts kinetic energy to electricity stored in the battery (1.5)", "marks": 1.5}, {"point": "Benefit: recovers energy, extends range, less wear on friction brakes (0.75)", "marks": 0.75}, {"point": "Limitation: reduced when battery is full/ at low speed or cold; needs friction brakes for hard stops (0.75)", "marks": 0.75}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns11', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS11a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS11a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS11a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS11a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'An electric vehicle uses regenerative braking.

b) State two safety precautions when a technician works on the high-voltage system. (2 marks)', 'b) Isolate the high-voltage system by switching off the vehicle, removing the service disconnect plug and waiting the specified time for the capacitors to discharge, then confirm with a meter that no voltage remains. Use insulated (rated) gloves and tools, follow the manufacturer''s procedure, remove metal jewellery, put a warning sign on the vehicle, and allow only trained persons to work.', null, '[{"point": "Switch off, disconnect the service plug/ wait for capacitors to discharge, verify zero voltage (1)", "marks": 1}, {"point": "Use insulated gloves and tools, follow manufacturer procedure, mark and isolate the area, trained staff only (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns11', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS11b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS11b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS11b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS11b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Hybrid electric vehicles are classified as micro, mild, full and plug-in hybrids.

a) Distinguish a mild hybrid from a full hybrid. (2.5 marks)', 'a) In a mild hybrid a small belt or integrated starter-generator provides stop-start, regenerative braking and a little torque assistance, but cannot propel the vehicle by itself. A full hybrid has a larger motor and battery and can drive the car on electric power alone at low speed for short distances, and its control unit blends engine and motor power for the best efficiency.', null, '[{"point": "Mild hybrid: small motor only assists the engine and gives stop-start/ regeneration; cannot drive the car on electric power alone (1.25)", "marks": 1.25}, {"point": "Full hybrid: bigger motor and battery can move the car on electric power alone for short distances, series-parallel power split (1.25)", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns12', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS12a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS12a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS12a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS12a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Hybrid electric vehicles are classified as micro, mild, full and plug-in hybrids.

b) State the main difference between a full hybrid and a plug-in hybrid, with two advantages of the plug-in type. (2.5 marks)', 'b) A plug-in hybrid has a much larger battery that can be recharged from a socket or charger, while a full hybrid is charged only by the engine and regenerative braking. The plug-in can cover a daily trip in electric mode with no fuel, so running costs and local emissions are lower, especially where the electricity is clean, and the petrol engine takes over on long trips, so there is no range anxiety.', null, '[{"point": "Plug-in hybrid has a larger battery that can be charged from an external supply (1)", "marks": 1}, {"point": "Advantages: longer electric-only range (daily trips with no fuel), lower running cost/ emissions when charged from clean electricity; petrol engine removes range anxiety (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns12', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS12b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS12b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS12b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS12b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Compare manual and automatic transmission.

a) Name the main components of a torque-converter automatic transmission. (2 marks)', 'a) Main parts: the torque converter (impeller, turbine and stator) in place of the clutch; planetary gear sets which give the different ratios; multi-plate clutches and brake bands that lock the planetary members; the oil pump and hydraulic valve body (or electronic solenoids and ECU) that control shifting; and automatic transmission fluid (ATF).', null, '[{"point": "Torque converter (impeller, turbine, stator) (1)", "marks": 1}, {"point": "Planetary gear sets, clutches/ brake bands, hydraulic valve body and ECU/ ATF pump (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns13', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS13a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS13a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS13a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS13a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Compare manual and automatic transmission.

b) Give three maintenance points for an automatic gearbox. (3 marks)', 'b) Check the ATF level with the engine running and at working temperature, and judge the fluid: red and clean is good, dark or burnt-smelling fluid shows overheating or wear. Change the fluid and filter at the interval in the manual using only the specified ATF type. Use the selector correctly (never into R or P while moving), do not tow the car with its driving wheels on the ground, and repair leaks and cooling-line faults early because heat is the main cause of failure.', null, '[{"point": "Check fluid level (engine running, at operating temperature) and condition (colour, smell) (1)", "marks": 1}, {"point": "Change fluid and filter at the recommended interval, with correct ATF type (1)", "marks": 1}, {"point": "Avoid towing with wheels on the ground/ do not shift to R or P while moving; check for leaks and warm up (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns13', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS13b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS13b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS13b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS13b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A rear-wheel-drive truck has a final drive with a differential.

a) Explain why a differential is needed. (2 marks)', 'a) When a vehicle turns, the outer wheel covers a longer distance than the inner one in the same time. If both were fixed to one axle shaft, tyres would scrub and slip and steering would be hard. The differential splits the torque equally but allows the two wheels to rotate at different speeds.', null, '[{"point": "In a turn the outer wheel travels a longer path than the inner wheel and must rotate faster (1)", "marks": 1}, {"point": "Differential allows the two driven wheels to turn at different speeds while sharing the drive torque (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns14', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS14a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS14a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS14a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS14a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A rear-wheel-drive truck has a final drive with a differential.

b) A final drive has a pinion of 9 teeth and a crown wheel of 37 teeth. Find the ratio, and the crown wheel speed when the propeller shaft turns at 2200 rpm. (3 marks)', 'b) Final drive ratio = teeth on crown wheel / teeth on pinion = 37 / 9 = 4.11 : 1. The crown wheel (and so the differential carrier) speed = 2200 / 4.11 = 535 rpm (535.1).', null, '[{"point": "Ratio = 37/9 = 4.11 : 1 (1.5)", "marks": 1.5}, {"point": "Crown wheel speed = 2200/4.11 = 535 rpm (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns14', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS14b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS14b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS14b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS14b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The steering of a car with hydraulic power steering has become heavy and noisy.

a) Give three possible causes. (3 marks)', 'a) Low fluid level from a leak, or air in the system, makes the pump whine and reduces assistance; a loose or worn belt or a worn pump cannot build pressure; low tyre pressure, dry or worn ball joints, tie-rod ends or rack, or bad alignment also increase the steering effort.', null, '[{"point": "Low fluid level / air in the system/ leaking hose or seals (1)", "marks": 1}, {"point": "Slipping or broken pump belt, worn pump (1)", "marks": 1}, {"point": "Low tyre pressure, worn or dry joints/ rack, wrong alignment (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns15', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS15a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS15a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS15a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS15a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The steering of a car with hydraulic power steering has become heavy and noisy.

b) Describe how you would check and correct the system. (2 marks)', 'b) Check the reservoir level and the colour of the fluid, look for leaks at hoses, pump and rack seals and repair them, top up with the specified fluid and bleed the air by turning the wheel lock to lock with the engine running. Adjust or renew the belt, test the pump pressure with a gauge, set the tyre pressure and inspect the steering and suspension joints, replacing worn parts.', null, '[{"point": "Check fluid level and condition, inspect hoses and joints for leaks; bleed air by turning lock to lock (1)", "marks": 1}, {"point": "Check belt tension and pump pressure, tyre pressure and steering joints; repair or replace (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns15', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS15b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS15b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS15b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS15b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A passenger complains that the car bounces excessively after a bump.

a) What is the function of a shock absorber (damper)? (2 marks)', 'a) The spring stores energy when the wheel meets a bump and would keep oscillating. The shock absorber forces oil through small valves and so converts the energy of the oscillations to heat, damping the movement quickly, which keeps the tyre pressed to the road for steering and braking and gives comfort.', null, '[{"point": "Damps the oscillations of the spring by converting the motion energy into heat (1)", "marks": 1}, {"point": "Keeps the tyre in contact with the road for handling and braking; improves comfort (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns16', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS16a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS16a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS16a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS16a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A passenger complains that the car bounces excessively after a bump.

b) Describe three ways to test whether a shock absorber is worn. (3 marks)', 'b) Bounce test: push down hard on each corner of the car and release; a good damper stops the body within one or two movements, a worn one keeps bouncing. Visual check: oil on the body of the damper, a bent rod, or worn rubber bushes and mountings. Road test and tyre check: noise over bumps, excessive nose dive when braking, uneven cupped tyre wear; a workshop damper tester gives a numerical result.', null, '[{"point": "Bounce test: press down on the corner; it should settle in 1-2 cycles (1)", "marks": 1}, {"point": "Look for oil leakage and damaged mountings/ bushes (1)", "marks": 1}, {"point": "Road test for noise, nose dive, cupping wear on the tyres, or test on a damper tester (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns16', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS16b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS16b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS16b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS16b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The engine oil of a car is labelled SAE 10W-40.

a) Explain the meaning of 10W-40. (2 marks)', 'a) It is a multigrade oil. The number before W (winter) gives the cold viscosity: the lower it is, the easier the oil flows at low temperatures so the engine cranks and is lubricated quickly. The second number, 40, shows the viscosity at normal operating temperature; the oil behaves like a thin 10W oil when cold and as a 40 grade when hot.', null, '[{"point": "10W = winter grade, flow at low temperature (the lower the number the easier cold starts) (1)", "marks": 1}, {"point": "40 = viscosity at operating temperature (100 C); multigrade oil behaves like thin oil when cold and thicker oil when hot (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns17', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS17a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS17a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS17a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS17a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The engine oil of a car is labelled SAE 10W-40.

b) A vehicle is to be used in a cold high-altitude area in winter. Which oil change would you recommend and why? State two other tasks done during an oil change. (3 marks)', 'b) Choose an oil with a lower winter rating such as 5W-30 or 0W-30 (only if the manual approves it) because thick oil in the cold is slow to reach the bearings and makes starting difficult, which causes most engine wear. During the oil change also replace the oil filter and the drain-plug washer, warm the engine so that the oil drains well, check the level after running and look for leaks, and reset the service indicator.', null, '[{"point": "Lower W number (e.g. 5W-30 or 0W-30 as the manual allows), for easy cold start and quick lubrication (1.5)", "marks": 1.5}, {"point": "Replace the oil filter and drain plug washer (0.75)", "marks": 0.75}, {"point": "Check for leaks, inspect the oil condition/ reset service reminder (0.75)", "marks": 0.75}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns17', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS17b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS17b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS17b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS17b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A compression test is made on a four-cylinder petrol engine whose manufacturer gives 1100 kPa as the standard value.

a) Describe the procedure for the test. (3 marks)', 'a) Run the engine to working temperature, switch it off and disable the ignition and fuel pump; remove all the spark plugs and clean around the holes. Screw the compression gauge into the first cylinder, hold the throttle fully open and crank the engine for four or five compression strokes until the reading stops rising; note it, release the gauge and repeat for each cylinder.', null, '[{"point": "Warm engine, switch off, disable ignition and fuel, remove all spark plugs (1)", "marks": 1}, {"point": "Fit the gauge in the plug hole, open throttle fully, crank the engine 4-5 compression strokes (1)", "marks": 1}, {"point": "Record the highest reading for each cylinder and compare (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns18', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS18a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS18a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS18a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS18a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A compression test is made on a four-cylinder petrol engine whose manufacturer gives 1100 kPa as the standard value.

b) The readings are 1090, 1100, 520 and 1085 kPa. What is the fault? How do you confirm it? (2 marks)', 'b) Cylinder 3 has a very low reading compared with the others, so there is a leak. To find the cause, add a spoonful of engine oil to that cylinder and test again: if the pressure rises, the piston rings or cylinder wall are worn, because the oil temporarily seals them; if it stays low, the valves are leaking or the head gasket is blown, and a leak-down test or inspection will show which.', null, '[{"point": "Cylinder 3 is low (about half the standard value), the others are normal (0.5)", "marks": 0.5}, {"point": "Possible cause: leaking valve, worn rings or a blown gasket between neighbouring cylinders; wet test: add a little oil - if pressure rises the rings are worn, if not the valves/ gasket (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns18', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS18b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS18b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS18b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS18b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A four-cylinder four-stroke petrol engine has a bore of 86 mm, a stroke of 86 mm and a compression ratio of 10 : 1.

a) Calculate the swept volume of one cylinder, the clearance volume and the total displacement. (3 marks)', 'a) Swept volume of one cylinder = (pi/4) x d^2 x L = 0.7854 x 8.6^2 x 8.6 = 499.6 cc. Compression ratio r = (Vs + Vc)/Vc, so Vc = Vs/(r - 1) = 499.6/9 = 55.5 cc. Total displacement = 4 x 499.6 = 1998 cc, about 2.0 litres.', null, '[{"point": "Swept volume = pi/4 x 8.6^2 x 8.6 = 499.6 cc (1)", "marks": 1}, {"point": "Clearance volume = Vs/(r - 1) = 499.6/9 = 55.5 cc (1)", "marks": 1}, {"point": "Total displacement = 4 x 499.6 = 1998 cc (about 2.0 litres) (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns19', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS19a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS19a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS19a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS19a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A four-cylinder four-stroke petrol engine has a bore of 86 mm, a stroke of 86 mm and a compression ratio of 10 : 1.

b) The engine gives a torque of 120 N m at 5000 rpm. Find the brake power. (2 marks)', 'b) Brake power P = 2 pi N T / 60 = 2 x 3.1416 x 5000 x 120 / 60 = 62 832 W, i.e. about 62.8 kW.', null, '[{"point": "P = 2 pi N T/60 (1)", "marks": 1}, {"point": "= 2 pi x 5000 x 120/60 = 62.8 kW (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns19', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS19b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS19b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS19b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS19b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A car has a top-gear ratio of 0.8, a final drive ratio of 4.1 and a wheel rolling radius of 0.30 m.

a) Calculate the vehicle speed in km/h when the engine runs at 3000 rpm in top gear (no slip). (3 marks)', 'a) Overall ratio = 0.8 x 4.1 = 3.28, so wheel speed = 3000 / 3.28 = 914.6 rpm. One wheel revolution moves the car 2 pi r = 2 x 3.1416 x 0.30 = 1.885 m. Speed = 914.6 x 1.885 = 1724 m/min = 103.4 km/h.', null, '[{"point": "Wheel speed = 3000/(0.8 x 4.1) = 914.6 rpm (1)", "marks": 1}, {"point": "Distance per revolution = 2 pi x 0.30 = 1.885 m (1)", "marks": 1}, {"point": "Speed = 914.6 x 1.885 x 60/1000 = 103.4 km/h (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns20', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS20a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS20a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS20a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS20a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A car has a top-gear ratio of 0.8, a final drive ratio of 4.1 and a wheel rolling radius of 0.30 m.

b) The car uses 6.5 litres of petrol per 100 km and has a 45-litre tank. Find the range and the fuel cost per 100 km if petrol costs Nu 95 per litre. (2 marks)', 'b) Range = (45 / 6.5) x 100 = 692 km. Cost per 100 km = 6.5 litres x Nu 95 = Nu 617.50 (price assumed for the problem).', null, '[{"point": "Range = 45/6.5 x 100 = 692 km (1)", "marks": 1}, {"point": "Cost = 6.5 x 95 = Nu 617.50 per 100 km (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns20', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS20b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS20b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS20b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS20b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The colour of exhaust smoke helps a mechanic to diagnose engine faults.

a) State what is indicated by blue, black and white smoke from a diesel engine. (3 marks)', 'a) Blue smoke means that lubricating oil is entering the combustion chamber, usually through worn piston rings, cylinders, valve-stem seals or turbocharger seals. Black smoke means incomplete combustion from an over-rich mixture: a blocked air filter, worn or leaking injectors, an overloaded engine or wrong injection timing. White smoke (not steam) is unburnt fuel or water: a cold engine, retarded injection, low compression, or coolant leaking into the cylinder through a faulty head gasket.', null, '[{"point": "Blue: lubricating oil burning (worn rings/ valve guides/ turbo seals) (1)", "marks": 1}, {"point": "Black: incomplete combustion, too much fuel or too little air (dirty air filter, faulty injectors, overload) (1)", "marks": 1}, {"point": "White: unburnt fuel/ water vapour: cold engine, late injection, low compression, coolant leak (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns21', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS21a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS21a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS21a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS21a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The colour of exhaust smoke helps a mechanic to diagnose engine faults.

b) State two checks to remedy each of black and blue smoke. (2 marks)', 'b) For black smoke: replace or clean the air filter, check the turbocharger and intercooler hoses for leaks, and test the injectors and the injection timing. For blue smoke: check the oil level, perform a compression or leak-down test to find worn rings and cylinders, and replace the valve-stem seals or the turbocharger seals as needed.', null, '[{"point": "Black: clean/ replace air filter, test injectors and injection timing (1)", "marks": 1}, {"point": "Blue: compression/ leak-down test of rings and cylinders, replace valve-stem seals and check turbo seals/ oil level (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns21', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS21b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS21b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS21b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS21b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A driver from a plain area has to drive a loaded truck on mountain roads.

a) State four driving practices that make a descent safe. (3 marks)', 'a) Select the low gear before starting down, the same gear that would be needed to climb the slope; use the engine or exhaust brake to hold speed and apply the service brakes only in short periods; never coast in neutral or with the engine off (the brake servo and the steering assistance would be lost); keep a safe speed and distance, give the uphill vehicle the way and sound the horn at blind curves.', null, '[{"point": "Use low gear (same gear as for climbing) before starting the descent (0.75)", "marks": 0.75}, {"point": "Use engine/ exhaust brake, keep brakes for short applications (0.75)", "marks": 0.75}, {"point": "Do not coast in neutral or switch off the engine (0.75)", "marks": 0.75}, {"point": "Keep a safe speed and gap, give way to uphill traffic, use horn at blind bends (0.75)", "marks": 0.75}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns22', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS22a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS22a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS22a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS22a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A driver from a plain area has to drive a loaded truck on mountain roads.

b) State two checks on the vehicle before such a trip and two effects of high altitude on an engine. (2 marks)', 'b) Before the trip check the brake system (lining wear, fluid level, no air leaks), tyres and their pressure, steering, coolant and lights. At high altitude the air is thinner, so a naturally aspirated engine takes in less oxygen, loses power (roughly 10 percent for each 1000 m, depending on the engine) and may give black smoke because the mixture becomes rich; a turbocharged engine suffers less.', null, '[{"point": "Checks: brakes (lining, fluid, air leaks), tyres, steering, coolant, lights (1)", "marks": 1}, {"point": "Altitude: thinner air reduces the air charge and power (about 10 % per 1000 m for naturally aspirated engines), richer mixture/ more smoke, turbo compensates (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns22', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS22b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS22b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS22b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS22b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A workshop uses vehicle lifts, jacks and axle stands.

a) List four safety rules for lifting a vehicle. (3 marks)', 'a) Place the vehicle on level, firm ground with the handbrake on and wheels chocked; lift only at the manufacturer''s jacking points; once raised, support the vehicle on axle stands or the lift safety locks and never work under a jack alone; use equipment rated above the vehicle mass, keep the area clear and lower the vehicle slowly.', null, '[{"point": "Park on level hard ground, apply handbrake, chock the wheels (0.75)", "marks": 0.75}, {"point": "Lift only at the lifting points given by the manufacturer (0.75)", "marks": 0.75}, {"point": "Support with axle stands/ locked lift, never work under a vehicle held only by a jack (0.75)", "marks": 0.75}, {"point": "Check capacity of the jack/ lift, keep people and tools away and lower slowly (0.75)", "marks": 0.75}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns23', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS23a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS23a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS23a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS23a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A workshop uses vehicle lifts, jacks and axle stands.

b) List four items of personal protective equipment (PPE) used in a workshop and the purpose of each. (2 marks)', 'b) Safety shoes protect the feet from heavy parts and slippery oil; gloves protect the hands from cuts, hot parts and chemicals; goggles or a face shield protect the eyes from splashes, grinding sparks and dust; overalls keep clothing and skin clean, and ear protection or masks guard hearing and lungs against noise, dust and fumes.', null, '[{"point": "Safety shoes - protect feet from falling objects and oil (0.5)", "marks": 0.5}, {"point": "Gloves - protect from cuts, chemicals and heat (0.5)", "marks": 0.5}, {"point": "Goggles/ face shield - protect eyes from splashes, sparks and dust (0.5)", "marks": 0.5}, {"point": "Overall/ ear plugs/ mask - protect clothing, hearing and lungs (0.5)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns23', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS23b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS23b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS23b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS23b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A fire breaks out in a car workshop.

a) Name the three elements needed for fire and the classes of fire for petrol, electrical equipment and ordinary combustibles such as paper. (2.5 marks)', 'a) Fire needs fuel, oxygen and heat, and removing any one of them stops it. Petrol and oil fires are flammable liquid fires (class B), fires from paper, wood, cloth and rubber are class A (ordinary combustibles), and fires in live electrical equipment are electrical fires (class E in some schemes).', null, '[{"point": "Fuel, oxygen (air) and heat/ ignition source (fire triangle) (1)", "marks": 1}, {"point": "Petrol: flammable liquid fire (class B); electrical (class E/ electrical fire); paper/ wood: class A (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns24', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS24a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS24a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS24a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS24a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A fire breaks out in a car workshop.

b) Which extinguisher would you use for each, and what immediate actions follow when the alarm is raised? (2.5 marks)', 'b) For petrol and oil use foam or dry powder (never a water jet, which spreads the burning liquid); for live electrical equipment use CO2 or dry powder after switching off the power; for ordinary combustibles use water or foam. Raise the alarm, switch off the electricity and disconnect the battery, move people out by the exit route, call the fire service, and fight the fire with an extinguisher only if it is small and the way out is clear.', null, '[{"point": "Petrol: foam or dry powder/ CO2, not water; electrical: CO2 or dry powder; paper: water or foam (1.25)", "marks": 1.25}, {"point": "Raise the alarm, disconnect power/ battery, evacuate, call fire service, use extinguisher only if safe (1.25)", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns24', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS24b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS24b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS24b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS24b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A transport company wants to introduce planned preventive maintenance for its buses.

a) State the difference between preventive, corrective (breakdown) and predictive maintenance. (3 marks)', 'a) Preventive maintenance is done at fixed distances or time intervals (oil change, filters, inspection) to avoid failures. Corrective or breakdown maintenance is the repair carried out after the part has failed. Predictive maintenance uses condition monitoring such as oil analysis, vibration, temperature and scanner data so that a part is replaced when it shows signs of wear but before it fails.', null, '[{"point": "Preventive: scheduled servicing by km or time before failure (1)", "marks": 1}, {"point": "Corrective: repair after failure (1)", "marks": 1}, {"point": "Predictive: condition monitoring (oil analysis, vibration, diagnostics) to repair when signs of wear appear (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns25', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS25a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS25a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS25a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS25a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A transport company wants to introduce planned preventive maintenance for its buses.

b) Name two records kept in a workshop and the purpose of each. (2 marks)', 'b) The job card records the customer''s complaint, the work carried out, parts used, labour time and the approval of the work, and is the basis for the bill. The vehicle history (service) record shows all the work done on a vehicle so that repeated faults, due services and warranty claims can be tracked; the stores register keeps spare parts and consumables under control.', null, '[{"point": "Job card/ work order - record of complaint, work done, parts and labour (1)", "marks": 1}, {"point": "Vehicle history/ service record and stores (spare-parts) register - track repeat faults, costs, warranty and stock (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns25', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS25b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS25b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS25b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS25b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The spark plugs of a petrol engine are removed for inspection.

a) State what the following plug conditions indicate: (i) light grey/ tan insulator, (ii) dry black sooty deposit, (iii) wet oily deposit. (3 marks)', 'a) (i) A light grey or tan colour shows normal combustion and the correct heat range. (ii) Dry black soot shows a rich mixture, a clogged air filter, weak ignition or a plug that is too cold. (iii) A wet, oily deposit shows that engine oil is getting into the cylinder through worn rings, cylinder walls or valve-stem seals.', null, '[{"point": "(i) normal: correct heat range and mixture (1)", "marks": 1}, {"point": "(ii) rich mixture, weak ignition or too cold a plug (1)", "marks": 1}, {"point": "(iii) oil entering the cylinder: worn rings or valve seals (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns26', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS26a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS26a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS26a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS26a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The spark plugs of a petrol engine are removed for inspection.

b) What is the meaning of the heat range of a spark plug, and how is the plug gap set? (2 marks)', 'b) The heat range shows how quickly the plug carries heat from its tip to the cylinder head. A hot plug has a long insulator nose and retains heat, suiting low-load engines; a cold plug removes the heat quickly and suits high-power engines. The gap between the centre and the side electrode is measured with a wire feeler gauge and adjusted by bending only the side electrode to the manufacturer''s value, commonly about 0.7 to 1.1 mm.', null, '[{"point": "Heat range: ability to remove heat from the tip; a hot plug keeps the heat and burns off deposits, a cold plug dissipates heat quickly (1)", "marks": 1}, {"point": "Gap measured with a feeler gauge and set by bending the side electrode only, to the value in the manual (about 0.7-1.1 mm for many engines) (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns26', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS26b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS26b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS26b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS26b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Measuring instruments are used while overhauling an engine.

a) A vernier caliper has a main scale division of 1 mm and 50 vernier divisions equal to 49 mm. Find the least count, and the reading when the main scale shows 24 mm and the 13th vernier line coincides. (3 marks)', 'a) One vernier division = 49/50 = 0.98 mm, so the least count is 1 - 0.98 = 0.02 mm. Reading = main scale + (coinciding line x least count) = 24 + 13 x 0.02 = 24.26 mm.', null, '[{"point": "Least count = 1 mm - 0.98 mm = 0.02 mm (1.5)", "marks": 1.5}, {"point": "Reading = 24 + 13 x 0.02 = 24.26 mm (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns27', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS27a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS27a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS27a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS27a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Measuring instruments are used while overhauling an engine.

b) Name the instrument used to check (i) the cylinder bore for wear and out-of-roundness and (ii) the tightening of a cylinder head bolt, with one point on correct use of each. (2 marks)', 'b) (i) A dial bore gauge (or inside micrometer) is used at the top, middle and bottom of the cylinder, in line with and at right angles to the crankshaft, and the readings are compared to find the wear (taper) and ovality. (ii) A torque wrench is used to tighten the head bolts in the sequence and in the stages given by the manufacturer, with clean and lightly oiled threads, to the prescribed torque.', null, '[{"point": "(i) Bore (dial) gauge, read at several heights and two directions at right angles; compare with limit (1)", "marks": 1}, {"point": "(ii) Torque wrench, tighten in the specified order and stages to the given torque, clean threads (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns27', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS27b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS27b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS27b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS27b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The cooling system of a car uses a pressurised radiator with a coolant mixture.

a) Why is a coolant mixture of antifreeze and water used instead of plain water? (2.5 marks)', 'a) Antifreeze (ethylene or propylene glycol) mixed with water lowers the freezing point, so the block does not crack in winter, and raises the boiling point, which prevents boiling at high temperature. It also contains inhibitors which stop rust and corrosion of the aluminium and iron parts, lubricate the water pump seal and prevent scale.', null, '[{"point": "Lowers the freezing point and raises the boiling point (1.25)", "marks": 1.25}, {"point": "Corrosion inhibitors protect the metals and the water pump, prevents scale (1.25)", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns28', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS28a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS28a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS28a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS28a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The cooling system of a car uses a pressurised radiator with a coolant mixture.

b) What is the function of the radiator cap, and why must it not be opened when the engine is hot? (2.5 marks)', 'b) The cap keeps the system under pressure, typically about 90 to 110 kPa, which raises the boiling point of the coolant by about 20 degrees Celsius, and a vacuum valve admits coolant from the reservoir when the engine cools. The cap must never be opened on a hot engine because the pressure drops suddenly, the coolant flashes into steam and sprays out, causing serious burns.', null, '[{"point": "Pressure cap raises the system pressure (about 100 kPa) and boiling point; has a vacuum valve to let coolant return (1.5)", "marks": 1.5}, {"point": "Hot coolant under pressure flashes to steam and sprays out - serious burns (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns28', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS28b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS28b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS28b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS28b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A car involved in a minor collision has an airbag (SRS) system.

a) Describe how an airbag system works. (2.5 marks)', 'a) Crash sensors or accelerometers measure the sudden deceleration and send a signal to the airbag control unit. If it exceeds the set limit, the control unit fires the igniter in the inflator; a chemical charge produces gas that fills the bag within a few milliseconds, and the bag deflates through vents as the occupant sinks into it. It is a supplementary restraint which works together with the seat belt.', null, '[{"point": "Crash sensors/ accelerometer detect deceleration and signal the ECU (1)", "marks": 1}, {"point": "ECU fires an igniter in the inflator, gas inflates the bag in milliseconds, then it deflates; works with seat belts (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns29', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS29a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS29a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS29a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS29a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A car involved in a minor collision has an airbag (SRS) system.

b) State three precautions when working on a vehicle fitted with an airbag. (2.5 marks)', 'b) Switch off the ignition, disconnect the battery and wait for the time stated in the manual so that the reserve capacitor discharges; never test airbag circuits with a test lamp or an ordinary meter and avoid heat and impact on the modules; store and carry modules with the cover facing away from the body; after deployment replace the bag, damaged sensors and seat-belt pre-tensioners with approved parts.', null, '[{"point": "Disconnect the battery and wait the specified time before work (1)", "marks": 1}, {"point": "Do not use a test lamp/ ohmmeter on airbag circuits; do not drop or heat the module; carry it with the bag away from the body (1)", "marks": 1}, {"point": "Replace the airbag, sensors and the seat belt pre-tensioners after deployment; use only approved parts (0.5)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns29', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS29b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS29b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS29b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS29b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Anti-lock braking system (ABS).

a) Name the main components of ABS and state the function of the wheel-speed sensor. (2.5 marks)', 'a) Main parts: a wheel-speed sensor on each wheel, the electronic control unit, the hydraulic modulator with solenoid valves and a return pump, and the dashboard warning lamp. The sensor produces a signal in proportion to the wheel speed; the ECU compares the wheels and detects one that is slowing down much faster than the others, which means it is about to lock.', null, '[{"point": "Wheel-speed sensors, ECU, hydraulic modulator (valves and pump), warning lamp (1.5)", "marks": 1.5}, {"point": "Sensor sends wheel speed to the ECU so that wheel lock-up can be detected (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns30', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS30a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS30a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS30a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS30a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Anti-lock braking system (ABS).

b) Explain what the driver feels in the pedal during ABS operation and why a hard continuous pressure should be maintained. (2.5 marks)', 'b) The driver feels a rapid pulsing and hears a clicking noise in the brake pedal, because the modulator valves reduce, hold and re-apply the pressure several times per second. The driver should keep a firm, steady pressure and not pump the pedal; ABS keeps the wheels rotating near the point of maximum grip, so the car stops in a short distance and can still be steered around an obstacle.', null, '[{"point": "Pedal pulsation/ vibration and noise as the valves release and re-apply pressure rapidly (1.25)", "marks": 1.25}, {"point": "Pump the pedal never; keep firm pressure and steer: ABS keeps wheels near maximum grip and retains steering control (1.25)", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns30', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS30b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS30b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS30b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS30b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A scanner is connected to the OBD-II port of a modern petrol car with the check-engine lamp on.

a) What is OBD-II and where is the port usually located? (2 marks)', 'a) OBD-II is a standardised on-board diagnostic system in which the engine control unit monitors the emission-related sensors and actuators and stores a fault code (DTC, for example P0300) when a value is out of range. The 16-pin diagnostic connector is normally under the dashboard on the driver''s side.', null, '[{"point": "On-board diagnostics standard: ECU monitors emission-related sensors/ systems and stores diagnostic trouble codes (DTCs) (1)", "marks": 1}, {"point": "16-pin connector under the dashboard on the driver side (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns31', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS31a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS31a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS31a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS31a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A scanner is connected to the OBD-II port of a modern petrol car with the check-engine lamp on.

b) Describe the steps for using the scanner to diagnose the fault, and state why codes alone should not be used to replace parts. (3 marks)', 'b) Connect the scanner with the ignition on, read the stored codes and the freeze-frame data (conditions when the fault occurred); look up the meaning of each code, then inspect the related wiring, connectors, sensor and possible vacuum leaks and test the circuit with a multimeter; repair the fault, clear the code and road test to confirm that it does not return. A code shows which circuit or system is out of range, not necessarily which part is bad (a lean-mixture code may come from a vacuum leak, not the sensor), so parts must not be replaced just on the code.', null, '[{"point": "Connect with ignition on, read codes, note freeze-frame data (1)", "marks": 1}, {"point": "Look up the code, inspect related wiring/ sensor/ vacuum leaks, test the circuit and component, repair (1)", "marks": 1}, {"point": "Code points to a circuit or system, not always to a faulty part; clear the code and road test (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns31', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS31b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS31b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS31b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS31b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Vehicle emissions and their control.

a) Name three harmful gases in the exhaust of a petrol engine and one harmful effect of each. (3 marks)', 'a) Carbon monoxide (CO) is a poisonous gas that reduces the oxygen carried by the blood. Hydrocarbons (HC) are unburnt fuel which, with NOx and sunlight, form photochemical smog and some are carcinogenic. Oxides of nitrogen (NOx) form at high combustion temperature and cause acid rain, smog and lung irritation. Carbon dioxide (CO2) is not toxic but is a greenhouse gas.', null, '[{"point": "CO - poisonous, prevents blood from carrying oxygen (1)", "marks": 1}, {"point": "HC - unburnt fuel forms smog/ ozone, some are carcinogens (1)", "marks": 1}, {"point": "NOx - forms acid rain and smog, irritates lungs (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: UNCRD 7th EST country report Bhutan (roadworthiness and emission testing yearly/ six-monthly) https://uncrd.un.org/sites/default/files/7th-est_cbs_g2_bhutan.pdf ; BCTA emission testing page https://bcta.gov.bt/emission/ (checked via search summaries only; the authority has changed from RSTA to BCTA)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns32', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS32a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS32a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS32a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS32a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Vehicle emissions and their control.

b) How is a vehicle''s emission level checked in Bhutan, and how often? (2 marks)', 'b) Vehicles must pass a periodic roadworthiness and emission test at an approved test centre. According to the UN country report, the test is yearly for private (non-commercial) vehicles and every six months for commercial vehicles, and the result is needed for renewing the vehicle registration. The transport regulator (now the Bhutan Construction and Transport Authority) supervises the testing, and the vehicle''s chassis number is verified at the test.', null, '[{"point": "Mandatory periodic roadworthiness and emission test at approved test centres; yearly for non-commercial and every six months for commercial vehicles (1.5)", "marks": 1.5}, {"point": "Linked to renewal of vehicle registration; the test authority is the transport authority (now BCTA) (0.5)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: UNCRD 7th EST country report Bhutan (roadworthiness and emission testing yearly/ six-monthly) https://uncrd.un.org/sites/default/files/7th-est_cbs_g2_bhutan.pdf ; BCTA emission testing page https://bcta.gov.bt/emission/ (checked via search summaries only; the authority has changed from RSTA to BCTA)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns32', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS32b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS32b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS32b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS32b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A customer wants to buy a used car and asks your advice.

a) List five points to check on the engine and under the car. (3 marks)', 'a) Start the engine from cold and listen for knocking or ticking, watch for blue, black or white smoke; check the oil (milky colour means coolant leakage; metal particles mean wear) and the coolant for rust or oil; look for oil, coolant and fuel leaks; inspect belts, hoses and the battery; look under the car for rust, weld marks and bent chassis members; test the steering, suspension, brakes, clutch and tyre wear on a road test.', null, '[{"point": "Engine starts easily, runs smoothly, no abnormal smoke or noise (0.6)", "marks": 0.6}, {"point": "Oil and coolant levels/ condition (milky oil or rusty coolant), no leaks (0.6)", "marks": 0.6}, {"point": "Belts, hoses, battery condition (0.6)", "marks": 0.6}, {"point": "Chassis and underbody for rust/ accident repair; exhaust (0.6)", "marks": 0.6}, {"point": "Steering and suspension play, brakes, tyre wear, clutch (0.6)", "marks": 0.6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns33', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS33a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS33a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS33a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS33a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A customer wants to buy a used car and asks your advice.

b) Which documents and records should be verified before the purchase? (2 marks)', 'b) Check that the registration certificate is genuine and that the chassis and engine numbers on the car match the papers, that the seller is the registered owner and there is no loan or lien on the vehicle, and that the roadworthiness and emission certificates, insurance and tax are valid; also ask for the service record and the history of accidents.', null, '[{"point": "Registration certificate (blue book), chassis and engine numbers matching, ownership and no dues/ loan (1)", "marks": 1}, {"point": "Valid fitness and emission test, insurance, service history, tax and no outstanding fines (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns33', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS33b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS33b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS33b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS33b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The oil pressure warning lamp of a car comes on during driving.

a) Explain what the driver should do and why. (2 marks)', 'a) The driver should stop safely at once and switch off the engine, because without oil pressure the bearings, camshaft and other moving parts run without a film of oil and can overheat and seize within a short time; the vehicle should be towed to the workshop if the cause is not simply low oil that can be topped up.', null, '[{"point": "Stop at a safe place at once and switch off the engine (1)", "marks": 1}, {"point": "Running without oil pressure causes bearing failure and seizure within minutes (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns34', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS34a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS34a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS34a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS34a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The oil pressure warning lamp of a car comes on during driving.

b) Give four causes of low oil pressure. (3 marks)', 'b) The oil level may be low because of a leak or consumption; the oil pump or the crankshaft and camshaft bearings may be worn so that the oil escapes too easily; a relief valve stuck open, or a blocked pick-up strainer or filter, reduces flow; oil diluted with fuel or coolant is too thin; and sometimes only the sender unit or its wiring is faulty, so check the real pressure with a gauge.', null, '[{"point": "Low oil level/ oil leak (0.75)", "marks": 0.75}, {"point": "Worn bearings or oil pump, or a stuck relief valve (0.75)", "marks": 0.75}, {"point": "Blocked oil strainer/ filter, thin diluted oil (fuel or coolant) (0.75)", "marks": 0.75}, {"point": "Faulty oil pressure sender or wiring (0.75)", "marks": 0.75}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns34', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS34b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS34b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS34b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS34b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Valve clearance (tappet) adjustment on an overhead valve engine.

a) Why is a small clearance left in the valve train, and what happens if it is too small or too large? (3 marks)', 'a) As the engine warms, the valve stem and gear expand. A small clearance prevents the valve from being held off its seat. If it is too small the valve will not close completely, loses heat to the seat, and burns, and compression is lost. If it is too large the tappets clatter, the valve opens late and closes early, so power and breathing are reduced.', null, '[{"point": "Clearance allows for thermal expansion of the valve train when hot (1)", "marks": 1}, {"point": "Too small: valve does not seat fully, burns and loses compression (1)", "marks": 1}, {"point": "Too large: noisy, late opening and early closing, reduced lift and power (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns35', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS35a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS35a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS35a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS35a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Valve clearance (tappet) adjustment on an overhead valve engine.

b) Describe the steps to adjust the clearance of one valve with a feeler gauge. (2 marks)', 'b) Turn the engine until the piston of that cylinder is at TDC on compression so that both valves are closed and the cam is on its base circle. Slide the feeler gauge of the specified thickness between the rocker and the valve stem; loosen the lock nut and turn the adjusting screw (or change the shim) until the gauge moves with a slight drag, then tighten the lock nut and recheck.', null, '[{"point": "Bring the piston to TDC on compression with both valves closed (cam base circle toward the follower) (1)", "marks": 1}, {"point": "Insert the correct feeler gauge, adjust the screw/ shim until a slight drag is felt, lock the nut and recheck (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns35', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS35b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS35b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS35b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS35b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A car''s air-conditioning system does not cool properly.

a) Name the four main components of a vapour-compression car air conditioner in the order in which refrigerant flows. (2 marks)', 'a) Compressor (compresses the gas and raises its pressure and temperature) - condenser (the hot gas releases heat to the air and becomes liquid) - expansion valve or orifice tube (pressure drops suddenly and the liquid cools) - evaporator (liquid refrigerant absorbs heat from the cabin air and evaporates) and then back to the compressor.', null, '[{"point": "Compressor - condenser - expansion valve (or orifice tube) - evaporator (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns36', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS36a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS36a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS36a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS36a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A car''s air-conditioning system does not cool properly.

b) Give four possible causes of poor cooling and two safety precautions when handling refrigerant. (3 marks)', 'b) Possible causes: too little refrigerant because of a leak; the compressor clutch not engaging or the belt slipping; a blocked condenser or failed condenser fan; a blocked cabin air filter or expansion valve and moisture in the system. Safety: refrigerant can freeze the skin and eyes, so wear goggles and gloves; recover it with a recovery machine instead of releasing it to the air; work in a ventilated area and never use a naked flame near the system.', null, '[{"point": "Low refrigerant due to leakage, compressor clutch/ belt not working, blocked condenser or failed condenser fan (1.5)", "marks": 1.5}, {"point": "Blocked cabin filter or expansion valve, moisture (0.5)", "marks": 0.5}, {"point": "Wear goggles and gloves; recover refrigerant with machine, never release it to air; work in ventilated area (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-ns36', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NS36b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS36b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS36b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS36b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A privately owned service centre in a Dzongkhag town services about 25 cars and light trucks a week. In the last six months customers have complained that (1) vehicles come back with the same fault within a few weeks, (2) the delivery date is often missed because spare parts are ordered only after the dismantling, (3) the final bill is much higher than the first verbal estimate, and (4) customers are not told what was replaced. The owner fears losing customers to a newly opened competitor.
Write a 500-word case study that critically examines how the service centre can improve its quality of work and customer service. Support your discussion with practical examples from an automobile workshop.

Question 1 (Root causes): Identify the main causes of the four complaints and explain how each one damages the workshop''s business. (10 marks)', 'Repeat faults ("comebacks") usually come from treating the symptom without finding the root cause, for example replacing a battery when the alternator is not charging. Other causes are the lack of a final road test and quality inspection, untrained technicians, and poor-quality or wrong spare parts. Each comeback costs the workshop free labour and parts, and takes bay time from paying customers.
Delays arise because parts are ordered after dismantling and because jobs are not scheduled in advance. A car stays on the lift while the technician waits for the part, so the bay is blocked and the promised date is missed.
Bills rise above the estimate because additional faults are found during the job and the customer is not asked before the work is done; nothing is written down. Customers who are not told what has been replaced doubt that the work was necessary.
All four weaken trust. In a small town, dissatisfied customers talk to others and move to the competitor, so the workshop loses repeat business and its reputation, and disputes may reach the consumer authorities.', null, '[{"point": "Repeat faults: incomplete diagnosis (symptoms treated, not the cause), no final test/ quality check, poorly trained technicians, wrong or poor parts", "marks": 3}, {"point": "Delays: no advance estimate of parts, no stock of common items, poor job scheduling", "marks": 3}, {"point": "Bills/ communication: no written estimate and no approval of extra work, no explanation or return of old parts", "marks": 3}, {"point": "Business impact: loss of trust, complaints, lost repeat customers, rework cost, warranty/ legal disputes", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-case1', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NC1Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A privately owned service centre in a Dzongkhag town services about 25 cars and light trucks a week. In the last six months customers have complained that (1) vehicles come back with the same fault within a few weeks, (2) the delivery date is often missed because spare parts are ordered only after the dismantling, (3) the final bill is much higher than the first verbal estimate, and (4) customers are not told what was replaced. The owner fears losing customers to a newly opened competitor.
Write a 500-word case study that critically examines how the service centre can improve its quality of work and customer service. Support your discussion with practical examples from an automobile workshop.

Question 2 (Improved work process): Describe a step-by-step service process, from the arrival of the vehicle to its delivery, that will solve the problems in the case. (20 marks)', '1. Reception. A service adviser receives the customer, listens to the complaint, inspects the car with the customer (marks scratches, fuel level, mileage), and opens a job card. Where possible the adviser takes a road test with the customer to confirm the symptom.
2. Diagnosis and estimate. A technician finds the cause, not just the symptom, using the manual, the scanner and test instruments (for example a voltage-drop test or a compression test). The adviser prepares a written estimate with parts and labour and the expected delivery time; the customer signs it. Any extra work found later is carried out only after the customer approves it by phone or in writing. Parts are ordered at the time of the estimate, and common items (filters, belts, pads, bulbs) are kept in stock, so the car does not wait.
3. Repair. The job is done by a competent technician following the manufacturer''s procedure, torque specifications and cleanliness, with good-quality parts. The workshop supervisor follows the progress of each job on a board so the schedule is controlled.
4. Inspection and delivery. A different person (supervisor or quality inspector) checks the work against the job card and a road test is made to confirm that the fault is cured. The vehicle is washed, the replaced parts are shown to the customer and the work is explained in simple words. The invoice follows the estimate, a warranty on parts and labour is stated, and the workshop phones the customer after a few days to check that all is well.', null, '[{"point": "Reception: record complaint, inspect with the customer, job card, road test before work", "marks": 4}, {"point": "Diagnosis and written estimate: find root cause with proper tools/ scanner, estimate of parts and labour with customer''s signature, additional work only after approval, advance order of parts", "marks": 6}, {"point": "Repair with technical standards, torque values, genuine/ quality parts, supervisor check, job tracking", "marks": 4}, {"point": "Final inspection and road test, cleaning, explaining the work and returning replaced parts, invoice matching the estimate, follow-up call/ warranty note", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-case1', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NC1Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
A privately owned service centre in a Dzongkhag town services about 25 cars and light trucks a week. In the last six months customers have complained that (1) vehicles come back with the same fault within a few weeks, (2) the delivery date is often missed because spare parts are ordered only after the dismantling, (3) the final bill is much higher than the first verbal estimate, and (4) customers are not told what was replaced. The owner fears losing customers to a newly opened competitor.
Write a 500-word case study that critically examines how the service centre can improve its quality of work and customer service. Support your discussion with practical examples from an automobile workshop.

Question 3 (Management measures): Suggest how the owner can measure and keep the improved quality: staff training, quality targets and the handling of complaints. (20 marks)', 'Training. The owner should train technicians in diagnosis (using the service manual, scanner and basic electrical and compression tests), in newer systems such as common-rail diesel and electronic stability, and in explaining work simply to customers. A skill matrix shows who can do what, and training is planned for the gaps; short courses with technical training institutes or the vehicle suppliers can be used.
Quality targets. Measure and display each month: the comeback rate (for example less than 2 percent of jobs), the share of vehicles delivered on the promised date, the difference between the estimate and the final bill, customer satisfaction from a short feedback form, and the use of the bays. Review the figures with the staff and reward the team that meets the targets.
Complaint handling. Each complaint is recorded, the customer is thanked and the vehicle rechecked at once; if the workshop is at fault the repair is redone free of charge, and the cause is traced (wrong diagnosis, part quality, a missed step) and corrected so that it is not repeated. A written warranty policy makes clear what is covered.
Support systems. Keep a vehicle history for every customer, calibrate torque wrenches and gauges regularly, buy parts only from approved suppliers, and keep the job cards for review.', null, '[{"point": "Training: diagnostic skills, manufacturers'' procedures, scanner use, customer communication; skill matrix; apprenticeships/ links with technical training institutes", "marks": 6}, {"point": "Performance measures: comeback rate, on-time delivery, customer satisfaction, average estimate versus bill, bay utilisation; targets reviewed monthly", "marks": 6}, {"point": "Complaint handling: record, apologise, investigate cause, correct free of charge if our fault, learn (corrective action), warranty policy", "marks": 5}, {"point": "Records, tools and supplier control: job-card history, calibrated tools, approved parts suppliers; incentives", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-case1', 3, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NC1Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A bus company operates 30 buses on a mountain highway with sharp curves, long climbs and descents between two towns about 180 km apart. During the last year the company had many road breakdowns, mostly from overheated engines, worn brake linings, burst tyres and broken leaf springs. The buses are repaired only when they break down, and the company has no record of costs by vehicle.
Write a 500-word case study that explains how a planned maintenance programme can improve the reliability and safety of the fleet and reduce its operating cost.

Question 1 (Maintenance programme): Design a preventive maintenance schedule for the buses (daily, weekly, and at stated distances) giving the main checks and replacements. (15 marks)', 'Daily (driver): check engine oil, coolant level, fuel, tyre condition and visible pressure, brake feel and air-pressure build-up, lights, horn, wipers, steering play, and look under the bus for leaks. A defect sheet is signed before the bus leaves.
Weekly or monthly (workshop): tyre pressures and wear patterns, wheel nut tightness, battery terminals and level, belts and hoses, grease the king-pin, shackle and propeller shaft joints, drain water from the air tanks and fuel filter.
By distance: every 5,000 to 10,000 km (the figure follows the manual and the road conditions) change the engine oil and oil filter, clean or replace the air filter and check the fuel filter; check brake-lining thickness, slack adjusters and brake drums; every 20,000 to 40,000 km change gearbox and differential oil, inspect leaf springs, shock absorbers, steering joints and tie-rod ends, check wheel alignment and the cooling system with a pressure test; renew coolant at the stated interval. Major units (engine, gearbox, rear axle) are scheduled for overhaul by distance or by condition, such as oil analysis and compression readings.
Each task is on a checklist, signed and recorded by the technician.', null, '[{"point": "Daily/ pre-trip driver checks: oil, coolant, tyres, brakes, lights, leaks, air pressure", "marks": 4}, {"point": "Weekly/ monthly checks: battery, belts and hoses, tyre pressures and wear, grease points, wheel nuts", "marks": 4}, {"point": "Periodic services by distance: engine oil and filters, air filter, brake lining inspection, transmission and differential oil, suspension and steering inspection", "marks": 5}, {"point": "Major work: overhaul intervals, records and checklists", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-case2', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NC2Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A bus company operates 30 buses on a mountain highway with sharp curves, long climbs and descents between two towns about 180 km apart. During the last year the company had many road breakdowns, mostly from overheated engines, worn brake linings, burst tyres and broken leaf springs. The buses are repaired only when they break down, and the company has no record of costs by vehicle.
Write a 500-word case study that explains how a planned maintenance programme can improve the reliability and safety of the fleet and reduce its operating cost.

Question 2 (Hill-route problems): Explain how the road conditions cause the four breakdown types in the case and what technical measures reduce each one. (20 marks)', 'Overheating happens on long climbs because the engine runs at full load for a long time and the cooling system is stressed, especially if the radiator fins are blocked by dust, the coolant is old, the thermostat sticks or the fan clutch is weak. Remedies: keep the radiator clean and flush it, use the correct antifreeze mixture, test the thermostat, fan and cap, avoid overloading and let the engine cool before opening the cap.
Brakes wear quickly on descents because the driver relies on the service brakes rather than the engine. Training the drivers to select a low gear and use the exhaust brake, regular measurement of lining thickness and drum condition, adjusting the slack adjusters, draining the air tanks and checking for air leaks, and renewing brake fluid where hydraulic, all keep the brakes cool and effective.
Tyres suffer from heat produced by frequent braking and cornering, under-inflation, overloading and bad alignment. Check pressures weekly when cold, rotate the tyres, align the axles, control the passenger and luggage load and withdraw tyres at the legal tread limit.
Springs: overloading and shocks from potholes fatigue the leaf springs; loose U-bolts and dry shackles worsen it. Inspect for cracked leaves and sagging, tighten the clamps, grease the pins and replace the broken leaves in pairs.', null, '[{"point": "Overheating: long climbs under full load, blocked radiator, weak thermostat/ fan/ coolant, air in the system; remedy: clean/ flush radiator, correct coolant mix, test thermostat/ fan, do not overload, stop and cool", "marks": 5}, {"point": "Brake wear: long descents, wrong gear; remedy: engine/ exhaust brake, correct gear, regular lining and drum inspection, adjusting slack adjusters, fluid/ air system checks", "marks": 5}, {"point": "Tyres: heat from braking and curves, wrong pressure, overload, misalignment; remedy: pressure checks, rotation, alignment, load control, replace worn tyres", "marks": 5}, {"point": "Springs: overload, shock loads on rough roads, corrosion; remedy: check load, replace cracked leaves, tighten U-bolts, grease the shackles", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-case2', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NC2Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
A bus company operates 30 buses on a mountain highway with sharp curves, long climbs and descents between two towns about 180 km apart. During the last year the company had many road breakdowns, mostly from overheated engines, worn brake linings, burst tyres and broken leaf springs. The buses are repaired only when they break down, and the company has no record of costs by vehicle.
Write a 500-word case study that explains how a planned maintenance programme can improve the reliability and safety of the fleet and reduce its operating cost.

Question 3 (Records and cost): Explain how vehicle records and cost analysis will help the manager, and list the indicators he should monitor. (15 marks)', 'A history card (or computer sheet) for each bus records every service, repair, part, tyre fitted, the distance and the days out of service, and the fuel used. Over a few months the manager can see which buses and which units fail often and what the real cost is.
Indicators to follow: operating cost per kilometre (fuel, maintenance, tyres, driver), fuel consumption in km per litre (a sudden fall points to a fuel or engine fault or poor driving), breakdowns per 10,000 km, the availability of the fleet (buses ready for service), tyre life in km and spare-parts cost per bus.
The data show whether it is cheaper to overhaul or replace an old bus, help to plan the spare parts stock (for example brake linings and tyres which are used continuously), reveal drivers or routes with excessive wear, and allow a realistic maintenance budget. Most companies find that the cost of planned maintenance is far lower than the cost of breakdowns, recovery, lost trips and accidents. A named maintenance manager reviews the figures monthly with the drivers and technicians.', null, '[{"point": "Vehicle history card: services, repairs, parts, tyres, downtime, fuel use for every bus", "marks": 4}, {"point": "Indicators: cost per km, fuel consumption (km/litre), breakdowns per 10,000 km, availability of buses, tyre life, spare parts cost", "marks": 5}, {"point": "Use of the data: decide to repair or replace, plan stocks of spares, find bad drivers/ routes, budget, compare preventive vs breakdown cost", "marks": 4}, {"point": "Management: assign responsibility, regular review meetings", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-case2', 3, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NC2Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE III
A taxi company in a hill town plans to replace 20 of its petrol taxis with battery electric vehicles (BEVs) over the next two years. The managers are worried about the charging time, the range on steep roads in winter, the training of their mechanics, and what to do with the batteries at the end of their life.
Write a 500-word case study that evaluates how the company can introduce electric taxis safely and economically.

Question 1 (Comparison): Compare a battery electric taxi with a petrol taxi for running cost, maintenance needs and performance on hilly roads. (10 marks)', 'Running cost: an electric car uses roughly 12 to 20 kWh per 100 km, so at a normal domestic or commercial tariff the energy cost per kilometre is much lower than petrol, particularly if charging is done overnight when it is cheaper. The higher purchase price is recovered by the fuel saving over the vehicle''s life.
Maintenance: there is no engine oil, oil filter, spark plugs, timing belt, clutch or exhaust to service, and the regenerative brakes last longer, so servicing is simpler and cheaper. Tyres, suspension, brakes, cabin filter, the battery coolant and software updates still need attention, and the high-voltage battery is expensive if it fails.
Hills: electric motors give full torque from standstill, so climbing is strong and quiet, and on descents regenerative braking returns energy. The range, however, falls on long steep climbs, with a full load of passengers, at high speed and in cold weather when the heater and battery heating use energy, so the real range must be tested on the taxi route.
Overall, BEVs suit town taxis with predictable daily distances and overnight charging, if charging is available.', null, '[{"point": "Running cost: electricity per km cheaper than fuel, depends on tariff and charging at night", "marks": 3}, {"point": "Maintenance: no oil, filters, spark plugs, clutch, exhaust; fewer moving parts; but battery, tyres, brakes, coolant for battery and software remain", "marks": 3}, {"point": "Hills: high torque from standstill, regeneration on descents; range falls with steep climbs, load and cold; heating uses energy", "marks": 3}, {"point": "Conclusion with a suitability remark", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-case3', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NC3Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC3Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE III
A taxi company in a hill town plans to replace 20 of its petrol taxis with battery electric vehicles (BEVs) over the next two years. The managers are worried about the charging time, the range on steep roads in winter, the training of their mechanics, and what to do with the batteries at the end of their life.
Write a 500-word case study that evaluates how the company can introduce electric taxis safely and economically.

Question 2 (Charging plan): Prepare a charging plan for the 20 taxis, covering charger type, location, power needs, safety of the installation and the routine for drivers. (20 marks)', 'Charger types. Most of the energy will be provided by AC chargers (for example 7 kW wall boxes) at the depot, where the taxis are parked overnight for six to ten hours, and one or two DC fast chargers (25 to 60 kW) at the depot or on the main route for quick top-ups on busy days. The connector and communication standard must match the cars that are bought.
Sizing. If a taxi runs 150 km per day and uses 15 kWh/100 km, it needs about 22.5 kWh per day, or about 3 to 4 hours at 7 kW. For 20 taxis the daily need is about 450 kWh, so about 10 AC points can charge two taxis each in turn during the night, with a total demand of about 70 kW. The utility must confirm the available capacity and the transformer, and the installation needs proper cables, circuit breakers, earth leakage protection (RCD) and a good earth.
Location and scheduling. The depot should have a covered, well-drained parking area with marked bays, lighting and signs; charging times are staggered with a timer or load management to avoid a high peak load and to use the cheaper night tariff.
Driver routine and safety. Charge normally to about 80 to 90 percent and avoid regular full discharges; check the cable and plug for damage before use, do not use damaged cables, never touch the connectors with wet hands or in heavy rain without protection, and know the emergency stop and fire-fighting procedure. Charging sessions and faults are recorded.', null, '[{"point": "Charger types: AC slow/ fast charging at the depot overnight, DC fast charger for top-up in the day; connector standards matched to the vehicles", "marks": 5}, {"point": "Sizing: energy per taxi per day, number of chargers, simple calculation of the load and the supply/ transformer, earthing, RCD and protection", "marks": 5}, {"point": "Location and operation: depot, rest points, scheduling to avoid peak load, parking and signs, weather protection", "marks": 5}, {"point": "Driver routine and safety: charge to 80-90 %, avoid deep discharge, cable care, no wet hands, emergency procedure, record of charging", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-case3', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NC3Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC3Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC3Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC3Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE III
A taxi company in a hill town plans to replace 20 of its petrol taxis with battery electric vehicles (BEVs) over the next two years. The managers are worried about the charging time, the range on steep roads in winter, the training of their mechanics, and what to do with the batteries at the end of their life.
Write a 500-word case study that evaluates how the company can introduce electric taxis safely and economically.

Question 3 (People and batteries): Explain how the company should prepare its mechanics for EV maintenance and how it should deal with batteries at the end of their life. (20 marks)', 'People. Technicians must be trained and certified in high-voltage (HV) safety: how to identify orange HV cables, switch off and lock out the system by removing the service plug, wait for the capacitors to discharge, prove the system dead with a rated meter, and use insulated gloves tested for the voltage. They also need training in using the scanner, reading battery state-of-health and cell balance, insulation-resistance testing and the cooling and thermal management of the pack. First-aid and emergency response for electric shock and battery fires should be practised.
Workshop. Provide insulated tools, class-rated gloves and face shields, an insulating floor mat, hooks to rescue a person from a live part, warning signs and a marked quarantine area for damaged EVs, and fire-fighting equipment suitable for lithium-ion fires.
Battery management in service. Follow the manufacturer''s charging advice, watch the battery''s state of health and temperature, and use the warranty; many packs are repaired module by module rather than replaced fully.
End of life. A pack at about 70 to 80 percent of its capacity is no longer suitable for a taxi but can serve as stationary storage (for example for solar systems or as backup power for the depot). After that the battery should be returned to the manufacturer or a certified recycler to recover lithium, nickel, cobalt and copper. Damaged batteries are stored in a cool, dry, ventilated place away from the buildings and never thrown away, because of fire risk and the toxic materials.', null, '[{"point": "Training: high-voltage safety and certification, diagnostics, insulation testing, battery management systems, first aid and emergency response", "marks": 5}, {"point": "Workshop preparation: insulated tools, PPE, isolation procedure, insulated mat, warning signs, fire extinguisher, tow and storage rules for damaged EVs", "marks": 5}, {"point": "Battery life: monitor state of health, thermal management, warranty, replace modules rather than the whole pack when possible", "marks": 5}, {"point": "End of life: second life stationary storage, return to manufacturer/ recyclers, safe storage and transport, no dumping", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-case3', 3, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NC3Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC3Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC3Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC3Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE IV
The residents of a valley town complain of smoke and dust from vehicles during the morning and evening traffic peak, especially on the main road near the school. A survey of 100 vehicles by the town''s environment office found that many older diesel pickups and light trucks emit black smoke, some petrol cars have a strong smell of unburnt fuel, and many drivers say that emission tests are only a formality to renew the registration.
Write a 500-word case study that explains how vehicle emissions can be reduced in the town, with technical and management measures.

Question 1 (Technical causes): Explain the technical causes of the black smoke from diesel vehicles and the smell of unburnt fuel from petrol cars, and name the harmful pollutants involved. (15 marks)', 'Diesel smoke: black smoke means that the fuel is not burning completely. The reasons are a blocked air filter or a leaking intercooler hose (too little air), worn, dirty or leaking injectors that spray poorly, wrongly set injection timing or a worn pump, an overloaded engine working at full fuel, a weak turbocharger and poor-quality fuel. The pollutants are soot particles (PM) which can enter the lungs, and nitrogen oxides (NOx).
Petrol cars: a smell of unburnt fuel comes from a rich mixture or misfire. The reasons are worn spark plugs or weak ignition coils, a dirty air filter, a faulty oxygen sensor or coolant temperature sensor that makes the ECU over-fuel, leaking injectors, or a catalytic converter that no longer works. The pollutants are hydrocarbons (HC), carbon monoxide (CO) and, at high temperature, NOx.
Effects: particulates cause breathing problems, CO reduces the oxygen carried by the blood, HC and NOx form smog and ground-level ozone, and NOx contributes to acid rain. In a valley, the pollution is trapped near the ground in the morning.
In general old vehicles with worn engines and poor maintenance are the main cause; regular servicing reduces most of the problem.', null, '[{"point": "Diesel black smoke: blocked air filter, worn or leaking injectors, wrong injection timing, overloading, weak turbo, dirty or low-quality fuel; soot (particulates) and NOx", "marks": 5}, {"point": "Petrol cars: rich mixture, misfire from worn plugs/ ignition, faulty oxygen sensor/ ECU, failed catalytic converter; HC and CO", "marks": 5}, {"point": "Effects of pollutants on health and environment (particulates - lungs; CO; HC - smog; NOx - acid rain/ ozone)", "marks": 3}, {"point": "Link with poor maintenance and old vehicles", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: UNCRD 7th EST country report Bhutan (roadworthiness and emission testing yearly/ six-monthly) https://uncrd.un.org/sites/default/files/7th-est_cbs_g2_bhutan.pdf ; BCTA emission testing page https://bcta.gov.bt/emission/ (checked via search summaries only; the authority has changed from RSTA to BCTA)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-case4', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NC4Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC4Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC4Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC4Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE IV
The residents of a valley town complain of smoke and dust from vehicles during the morning and evening traffic peak, especially on the main road near the school. A survey of 100 vehicles by the town''s environment office found that many older diesel pickups and light trucks emit black smoke, some petrol cars have a strong smell of unburnt fuel, and many drivers say that emission tests are only a formality to renew the registration.
Write a 500-word case study that explains how vehicle emissions can be reduced in the town, with technical and management measures.

Question 2 (Testing system): Describe how a sound vehicle emission-testing system should work (equipment, method, standards, pass or fail action) and how the weaknesses mentioned in the case can be corrected. (20 marks)', 'Equipment and method. For petrol vehicles a gas analyser measures CO and HC in the exhaust at idle and, for some standards, at raised speed; for diesel vehicles an opacity meter (smoke meter) measures the opacity during free acceleration. The engine must first be at normal temperature, the probe is placed deep in the tailpipe, and the instruments are calibrated regularly with reference gas and checked by an inspector.
Standards and action. The measured values are compared with the legal limits for the type and age of vehicle. A vehicle that passes gets a certificate with the date and readings; one that fails must be repaired (tune-up, injector or catalyst work) and retested, and it must not be given the registration renewal until it has passed.
Bhutan. Under the existing system, vehicles take a periodic roadworthiness and emission test at approved centres, yearly for private vehicles and every six months for commercial vehicles, and the result is needed for registration renewal; the authority now requires physical verification of the chassis number at the test so that the test cannot be done on the registration number alone.
Corrections. Make the test a real condition for renewal, with no later-date loopholes; add random roadside checks of smoky vehicles; audit and calibrate the test centres and use computer records and photos to prevent false results; apply fines for repeated violations and a repair-and-retest deadline; and run awareness campaigns so that drivers understand that the test protects their own health.', null, '[{"point": "Equipment and method: exhaust gas analyser for petrol (CO, HC), opacity meter (smoke) for diesel, warm engine, idle and raised speed test, calibrated equipment", "marks": 5}, {"point": "Standards and result: limits by vehicle type/ age, certificate, fail and retest after repair", "marks": 4}, {"point": "Bhutan system: periodic roadworthiness and emission test linked to registration renewal; chassis check (source)", "marks": 4}, {"point": "Correcting weaknesses: no renewal without test, random roadside checks, audit/ calibration of test centres, penalties, public awareness", "marks": 5}, {"point": "Clear structure", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: UNCRD 7th EST country report Bhutan (roadworthiness and emission testing yearly/ six-monthly) https://uncrd.un.org/sites/default/files/7th-est_cbs_g2_bhutan.pdf ; BCTA emission testing page https://bcta.gov.bt/emission/ (checked via search summaries only; the authority has changed from RSTA to BCTA)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-case4', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NC4Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC4Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC4Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC4Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE IV
The residents of a valley town complain of smoke and dust from vehicles during the morning and evening traffic peak, especially on the main road near the school. A survey of 100 vehicles by the town''s environment office found that many older diesel pickups and light trucks emit black smoke, some petrol cars have a strong smell of unburnt fuel, and many drivers say that emission tests are only a formality to renew the registration.
Write a 500-word case study that explains how vehicle emissions can be reduced in the town, with technical and management measures.

Question 3 (Action plan): Propose a practical five-point action plan for the town to cut vehicle emissions, including traffic management, fuel and vehicle technology, and community actions. (15 marks)', '1. Maintenance and fuel: organise tune-up and testing camps with local workshops, advise owners on filters, injectors and plugs, and encourage the use of good-quality fuel and the correct oil.
2. Traffic management: reduce idling and queues near the school with one-way systems, staggered timing, drop-off zones and enforced parking, introduce shuttle buses or shared transport, and provide safe walking and cycling paths.
3. Vehicle technology: gradually move taxis and government vehicles to electric or hybrid models, promote retirement of the oldest high-emission vehicles, and require functioning catalytic converters and particulate filters.
4. Community actions: no-idling campaigns, awareness in schools and the media, planting trees as green belts along the road, and a complaint line for smoky vehicles.
5. Monitoring: simple air-quality monitors at the school and the main road, publish the results monthly, and review the plan each year with the environment office, the transport authority and the community.', null, '[{"point": "Vehicle maintenance programme: tune-up camps, driver and owner awareness, cleaner fuel", "marks": 3}, {"point": "Traffic management: reduce idling and congestion, one-way/ timing at school, parking, public transport, walking and cycling paths", "marks": 4}, {"point": "Vehicle technology: encourage EVs/ hybrids, retire old polluting vehicles, catalyst/ DPF fitting", "marks": 4}, {"point": "Community and schools: awareness, no-idling campaigns, green belts, monitoring air quality, reporting", "marks": 2}, {"point": "Monitoring and review", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: UNCRD 7th EST country report Bhutan (roadworthiness and emission testing yearly/ six-monthly) https://uncrd.un.org/sites/default/files/7th-est_cbs_g2_bhutan.pdf ; BCTA emission testing page https://bcta.gov.bt/emission/ (checked via search summaries only; the authority has changed from RSTA to BCTA)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-case4', 3, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NC4Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC4Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC4Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC4Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE V
A young automobile technician wants to start a small tyre, wheel balancing and wheel alignment service centre on a busy highway. He has a budget for a tyre changer, a wheel balancer, a computerised alignment machine, an air compressor and a two-post lift. Many of his future customers will be truck and bus drivers who use the highway, and light-vehicle owners from the nearby town.
Write a 500-word case study that explains how the centre should be planned, equipped and operated safely and profitably.

Question 1 (Planning): List the factors to be considered in choosing the site and layout of the centre and the services it should offer first. (10 marks)', 'Site: the centre must be easily seen from the road with a safe entry and exit and enough parking and queuing space so that trucks do not block the highway. It needs a reliable three-phase electricity supply for the machines, water and drainage, and a suitable rent or land cost, and should be away from competitors where possible.
Layout: separate working areas for tyre removal and fitting, balancing, and alignment (the alignment bay needs a level floor and enough space for the vehicle to roll in straight), an airy storage for new and used tyres, a covered corner for the compressor, a waiting room with the price list, and a one-way vehicle movement.
Services: start with puncture repair, tyre fitting and removal, balancing, rotation, alignment of cars and light trucks and air checks, then tyre sales, suspension and steering inspection, and (later) heavy vehicle tyre service with a larger changer.
The owner must obtain the trade licence and the clearances required, and plan how the scrap tyres and rubber waste will be stored and disposed of.', null, '[{"point": "Site: visibility, safe entry and exit, parking and queue space, power and water supply, drainage, distance from competitors, rent/ cost", "marks": 3}, {"point": "Layout: separate bays for tyre fitting, balancing, alignment, a waiting area, storage for tyres, safe space for the compressor, flow of vehicles", "marks": 3}, {"point": "Services and customers: tyre sales and repair, puncture repair, balancing, alignment, rotation, nitrogen/ air, plus basic checks; separate heavy and light vehicle services", "marks": 3}, {"point": "Licences/ permits/ rules for business and the environment (waste tyres)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-case5', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NC5Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC5Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC5Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC5Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE V
A young automobile technician wants to start a small tyre, wheel balancing and wheel alignment service centre on a busy highway. He has a budget for a tyre changer, a wheel balancer, a computerised alignment machine, an air compressor and a two-post lift. Many of his future customers will be truck and bus drivers who use the highway, and light-vehicle owners from the nearby town.
Write a 500-word case study that explains how the centre should be planned, equipped and operated safely and profitably.

Question 2 (Technical operation): Describe the correct procedure for a tyre change with wheel balancing and a four-wheel alignment, and explain why each is important for the customer. (20 marks)', 'Tyre change. Place the vehicle at the lifting points, slacken the wheel nuts before lifting, remove the wheel and release the air. Break the bead on the changer, remove the old tyre and inspect the rim, valve and inside of the tyre for damage. Fit the new tyre with tyre lubricant, check its rotation direction and size, inflate to the pressure in the vehicle''s manual, and check for leaks. Refit the wheel and tighten the nuts in a star sequence to the specified torque with a torque wrench, and re-check after a short run.
Balancing. Clean the rim of mud and old weights, mount the wheel on the balancer, enter the width, diameter and offset, and spin it; the machine shows where to add weights, which are fixed on the inside or outside of the rim, and a second spin proves it. Imbalance causes vibration in the steering wheel or seat, uneven tyre wear and early damage to bearings and suspension parts.
Alignment. First check tyre pressures and look for worn ball joints, tie-rod ends and bearings, which must be repaired before the alignment. Place the car on the level alignment rack, fix the sensors to all four wheels, compensate for the run-out, and measure camber, caster and toe. Adjust to the manufacturer''s values using the eccentric bolts, tie-rod ends or shims, and print the report before and after the adjustment. Then road test the vehicle for the straight running. A correct alignment extends tyre life, saves fuel and gives stable steering.
Finally the customer is told what was done and when to return, and the work is recorded.', null, '[{"point": "Tyre change: loosen nuts, lift on correct points, remove wheel, deflate, break the bead, remove and inspect the tyre and rim, mount new tyre with lubricant, inflate to the correct pressure, torque the nuts in star pattern", "marks": 6}, {"point": "Balancing: clean wheel, mount on balancer, enter dimensions, spin, add weights at the indicated positions, repeat to check; effect of imbalance (vibration, wear, steering and bearing damage)", "marks": 6}, {"point": "Alignment: inspect tyres/ suspension, set the vehicle on the rack, fit sensors, measure camber, caster, toe, adjust to the manufacturer''s specification, printout and road test", "marks": 6}, {"point": "Customer advice and records", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-case5', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NC5Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC5Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC5Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC5Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE V
A young automobile technician wants to start a small tyre, wheel balancing and wheel alignment service centre on a busy highway. He has a budget for a tyre changer, a wheel balancer, a computerised alignment machine, an air compressor and a two-post lift. Many of his future customers will be truck and bus drivers who use the highway, and light-vehicle owners from the nearby town.
Write a 500-word case study that explains how the centre should be planned, equipped and operated safely and profitably.

Question 3 (Safety and profit): Discuss the safety measures in such a centre and the ways to make it profitable. (20 marks)', 'Safety. Tyres can explode when inflated or when a damaged rim fails, so heavy truck tyres should be inflated in a restraining cage or with a clip-on hose and a safety distance, the pressure must never exceed the maximum on the tyre, and damaged rims must be rejected. Lifts, jacks and stands must be used correctly and have safety locks; workers wear safety shoes, gloves, goggles and ear protection from the noise of the compressor and impact wrench. The compressor tank is drained daily and its safety valve tested; electrical connections must be earthed and protected; fire extinguishers must be near the stored tyres, which burn fiercely.
Profit. The owner should calculate the cost of the machines, rent, electricity and wages (fixed costs) and the cost of the tyres, valves and weights (variable costs), set the service prices to cover them with a margin, and order tyres in sizes that sell most so that money is not tied up in slow stock. Quality work with a clear warranty and a record of customers gives reminders for rotation and alignment. Fleet contracts with bus and truck operators give steady work, and satisfied customers bring more through recommendation.
Environment and records. Worn tyres must be stored in an orderly way and given to recycling or authorised disposal, never burned, and oil, grease and rubber waste are collected. Daily accounts and a stock register show the real profit.', null, '[{"point": "Safety: tyre cage/ inflation safety, never exceed the pressure, check rim damage, lift safety, PPE, noise, fire safety, compressor care, electrical safety", "marks": 7}, {"point": "Costing: fixed and variable costs, pricing of services and parts, margin on tyres, avoiding stock-out/ dead stock", "marks": 5}, {"point": "Customers: quality service, warranty, reminders, fleet contracts with truck/ bus operators, referrals", "marks": 4}, {"point": "Environment and records: used tyre disposal/ recycling, oil and rubber waste, accounts", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-case5', 3, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NC5Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC5Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC5Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC5Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE VI
A bus operator decides to overhaul the engine of a 10-year-old diesel bus that now consumes much oil, loses power on slopes and gives blue-white smoke. Compression tests show low and uneven readings. The workshop has the usual tools, a micrometer set, a bore gauge and a valve-grinding machine, but there is no written overhaul procedure and the previous overhaul of another bus was rejected after only 5000 km because the engine seized.
Write a 500-word case study that explains how the overhaul should be planned, carried out and checked to avoid a repeat of the failure.

Question 1 (Decision and planning): Explain how the workshop should decide whether the engine really needs an overhaul and how the job should be planned. (25 marks)', 'Diagnosis. Before dismantling, confirm the cause: measure the oil consumption per 1000 km, do compression and leak-down tests on each cylinder, check crankcase blow-by (heavy fumes from the breather), measure the oil pressure when hot, and examine the smoke. Low and uneven compression with blue-white smoke and oil use point to worn rings, cylinders and valve guides and justify an overhaul, but problems like worn injectors or a faulty turbocharger should be ruled out first because they are cheaper to cure.
Decision. Compare the estimated cost of the overhaul (parts, machining and labour) with the cost of an exchange or new engine and consider the age and the body condition of the bus and the availability of the genuine parts. If the bus has several years of useful life left, the overhaul is economical.
Planning. Write a step-by-step procedure from the workshop manual and list the specifications (clearances, torque values and wear limits). Prepare tools, gauges, the overhaul kit (pistons, rings, liners where needed, bearings, gaskets, seals), a clean place and trained mechanics, and decide the time schedule and the person who signs each stage. Disconnect the battery, drain fluids, mark the parts (cylinder numbers, bearing caps, pushrods) and keep them in order, and use lifting equipment correctly.', null, '[{"point": "Diagnosis: oil consumption, compression and leak-down, blow-by, oil pressure, smoke analysis, compare with the manual limits", "marks": 6}, {"point": "Decision: cost of overhaul against replacement/ exchange engine, expected remaining life of the bus, availability of parts", "marks": 5}, {"point": "Planning: written procedure, manual and service data, tools and gauges, parts and gasket kit order, bay, time, trained team, records", "marks": 8}, {"point": "Safety and cleanliness rules; keeping parts in order and marked", "marks": 4}, {"point": "Clear presentation", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 25,
    2700, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-case6', 1, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NC6Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 15.0, 1 from me_q where key = 'NC6Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 6.0, 2 from me_q where key = 'NC6Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.0, 3 from me_q where key = 'NC6Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE VI
A bus operator decides to overhaul the engine of a 10-year-old diesel bus that now consumes much oil, loses power on slopes and gives blue-white smoke. Compression tests show low and uneven readings. The workshop has the usual tools, a micrometer set, a bore gauge and a valve-grinding machine, but there is no written overhaul procedure and the previous overhaul of another bus was rejected after only 5000 km because the engine seized.
Write a 500-word case study that explains how the overhaul should be planned, carried out and checked to avoid a repeat of the failure.

Question 2 (Inspection and measurement): List the measurements to be made on the main parts and the action to take according to the results. (10 marks)', 'Cylinder bore: measure the diameter at the top, middle and bottom in two directions with a bore gauge; the difference gives taper and ovality. If it is beyond the limit in the manual, the cylinder is rebored to the next oversize with matching pistons (or the liner is replaced); the piston-to-bore clearance is then checked.
Crankshaft: measure each main journal and crank pin with a micrometer at two places and in two directions; if worn or oval beyond the limit, regrind to the standard undersize and fit undersize bearings, after cleaning the oil galleries. The end float is checked.
Cylinder head and valves: check flatness with a straight edge and a feeler gauge and have a warped head surfaced; inspect the valve seats and faces and regrind them and lap the valves; measure the valve-guide clearance and spring length and tension, and replace worn parts.
Piston rings: check the end gap in the unworn part of the bore and the groove clearance on the piston; wrong gap or clearance can cause the ring to jam or break.', null, '[{"point": "Cylinder bore: taper and out-of-roundness with a bore gauge; rebore/ liner replace; piston clearance", "marks": 3}, {"point": "Crankshaft journals and crankpins: micrometer for wear/ ovality; regrind and use undersize bearings; check oil holes", "marks": 3}, {"point": "Cylinder head and valves: flatness with straight edge, valve seats, guides, springs; grind or replace", "marks": 3}, {"point": "Piston ring gap and groove clearance", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-case6', 2, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NC6Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC6Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC6Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC6Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE VI
A bus operator decides to overhaul the engine of a 10-year-old diesel bus that now consumes much oil, loses power on slopes and gives blue-white smoke. Compression tests show low and uneven readings. The workshop has the usual tools, a micrometer set, a bore gauge and a valve-grinding machine, but there is no written overhaul procedure and the previous overhaul of another bus was rejected after only 5000 km because the engine seized.
Write a 500-word case study that explains how the overhaul should be planned, carried out and checked to avoid a repeat of the failure.

Question 3 (Quality and running-in): Explain the assembly precautions and the running-in procedure that will make sure the engine does not seize again, and the final tests. (15 marks)', 'Assembly. Everything must be spotlessly clean: wash the block and clear the oil galleries, because dirt scores the bearings and cylinder walls. Lubricate the bearings, piston rings and cylinders with clean oil during assembly, use new gaskets, seals, bearing shells and bolts as required, and check the bearing clearances (for example with plastigauge). Stagger the ring gaps around the piston, use a ring compressor, and match pistons and rods to their cylinders.
Torque and timing. Tighten the main bearing caps, connecting rod nuts and cylinder head bolts in the correct sequence and in stages to the specified torque, set the valve timing by the marks, adjust the valve clearances, fit a new oil filter and prime the oil pump so that the oil reaches the bearings before the first start.
First start. Fill with the correct oil and coolant, bleed the fuel system, start the engine without load and check oil pressure at once, leaks, noises and temperature.
Running-in. For the first several hundred kilometres run the engine at moderate speed and varying load, avoid full throttle, long idling and overloading, and keep the coolant and the oil under observation. Change the oil and filter after the first 500 to 1000 km (the manual figure), re-check the torque and the valve clearances and do a final compression and smoke test. Record the work and the readings on the bus''s history card.', null, '[{"point": "Cleanliness, oil passages cleared, parts lubricated on assembly, new gaskets and seals, correct bearing clearances", "marks": 4}, {"point": "Torque and sequence of head, main and rod bolts; valve timing marks; correct ring placement and gap staggered; oil pump and filter, fresh oil", "marks": 5}, {"point": "Priming the oil system, check coolant and fuel system, starting without load, check for leaks, pressure and temperature", "marks": 3}, {"point": "Running-in: low speed and varying load, no full load for the first period, oil change after the first few hundred km, re-torque and final inspection", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'automobile-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Automobile Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-autonew2-case6', 3, null, null, (select id from public.specialisations where code = 'automobile-engineering'), null)
  returning id
)
insert into me_q select 'NC6Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC6Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC6Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC6Q3';
commit;

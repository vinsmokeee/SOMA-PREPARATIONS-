-- ME Paper III (Technical, Water Engineering): new questions, batch 2: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'water-engineering', 'Water Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'water-engineering') is null then raise exception 'unknown specialisation water-engineering'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on water treatment.

a) What is aeration and why is it done? (2 marks)', 'a) Aeration is the process of bringing water into intimate contact with air. It adds oxygen, drives off dissolved gases such as carbon dioxide and hydrogen sulphide and volatile substances that cause taste and odour, and oxidises dissolved iron and manganese into insoluble forms that can then be removed by sedimentation and filtration. It is common for groundwater and for water from the bottom of reservoirs.', null, '[{"point": "Bringing water and air into close contact to add oxygen and release dissolved gases (CO2, H2S) and volatile taste/odour compounds; also oxidises dissolved iron and manganese so they can be removed (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns1', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS1a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on water treatment.

b) Name two types of aerators and describe one. (3 marks)', 'b) Types: spray aerators, cascade or tray aerators, diffused-air (bubble) aerators and mechanical aerators. In a cascade aerator the water flows down over a series of steps or trays; the film of water is thin and turbulent at each drop, so air is entrained and gas exchange takes place. It needs no power except the head of water available and is simple to build, which suits hill sites, but it needs some head and space.', null, '[{"point": "Two types named, e.g. spray, cascade/tray, diffused-air (bubble), mechanical (1 mark)", "marks": 1}, {"point": "One described clearly: e.g. cascade aerator - water falls over a series of steps or trays in thin films so that it takes up air (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns1', 2, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS1b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on coagulation.

a) Why is a coagulant added to raw water? (2 marks)', 'a) Fine clay and organic particles in raw water are colloids; they carry electric charges of the same sign, repel each other and stay suspended for days, so plain settling does not remove them. A coagulant added to the water neutralises these charges and forms sticky precipitates (flocs) that capture the colloids and grow large enough to settle and be filtered.', null, '[{"point": "Very fine colloidal particles carry like charges and do not settle by themselves; the coagulant neutralises the charge and forms sticky flocs that settle (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns2', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS2a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on coagulation.

b) Name two coagulants. State the order of the treatment units in which the coagulant is mixed, flocculated and settled. (3 marks)', 'b) Common coagulants are alum (aluminium sulphate), ferric chloride, ferrous sulphate with lime, and poly-aluminium chloride. The sequence is: rapid (flash) mixing to disperse the coagulant quickly; flocculation with slow stirring to let the flocs grow; sedimentation to settle the flocs; and then filtration and disinfection.', null, '[{"point": "Two coagulants, e.g. alum (aluminium sulphate), ferric chloride/ferrous sulphate, poly-aluminium chloride (1 mark)", "marks": 1}, {"point": "Sequence: rapid mix, then flocculation (slow stirring), then sedimentation, then filtration (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns2', 2, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS2b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on filtration.

a) State three differences between a slow sand filter and a rapid sand filter. (3 marks)', 'a) (1) Rate: a slow sand filter works at a very low rate (of the order of 0.1 to 0.4 m3/m2/h) while a rapid filter works at about 5 m3/m2/h or more. (2) Area: therefore a slow filter needs a much larger area for the same flow. (3) Cleaning: a slow filter is cleaned by scraping off the top few centimetres of sand after weeks or months; a rapid filter is backwashed with clean water every day or two. (4) A slow filter depends on the biological film (schmutzdecke) on the sand surface and needs no coagulant, whereas a rapid filter usually follows coagulation and sedimentation.', null, '[{"point": "Any three differences, e.g. rate of filtration (slow about 0.1-0.4 m/h; rapid about 5 m/h or more); effective size of sand (finer in slow); cleaning by scraping the top layer versus backwashing; biological layer (schmutzdecke) in slow filters; area needed (much larger for slow); need for pre-treatment/coagulation (1 mark each)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns3', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS3a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on filtration.

b) Why is a slow sand filter suitable for a small rural scheme? (2 marks)', 'b) A slow sand filter has no moving parts, needs no chemicals and no electricity, can be built and cleaned by trained villagers, and removes turbidity and most microbes well when the raw water is not very turbid; this suits small rural schemes with limited funds and skills.', null, '[{"point": "Simple, no chemicals or power, low operating skill, good removal of turbidity and microbes with a biological layer (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns3', 2, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS3b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on intakes.

a) List four factors to be considered when selecting the site of an intake on a river. (2 marks)', 'a) The site should be (1) upstream of the town and of any sewage or industrial outfall so the water is of good quality; (2) where the river has sufficient depth and flow even in the driest season; (3) on a stable bank that is not eroding or silting up; (4) safe from floods, landslides and floating debris, with road access for operation and maintenance; and (5) as near as practicable to the treatment works.', null, '[{"point": "Any four factors: good quality water (upstream of pollution), adequate depth/flow even in the dry season, stable non-eroding bank, protection from floods and debris, access, nearness to the treatment plant, minimum sediment (outer side of a bend is deeper but concave bank also has sediment risk) (0.5 mark each)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns4', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS4a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on intakes.

b) Name three types of intake structures and state where each is used. (3 marks)', 'b) (1) A river or stream intake (a bank-side chamber or a tower in the stream with screens and gates) is used where water is drawn directly from a river. (2) A reservoir intake tower with gates at different levels is used at dams to draw the best-quality water at different depths. (3) A spring collection chamber (a spring box) is used in hill villages to collect water emerging from a spring. An infiltration gallery or well near a river is used where the surface water is turbid and the bed is sandy.', null, '[{"point": "Three types, e.g. river/ stream intake (tower or bank-side), canal intake, reservoir intake tower, spring chamber, infiltration gallery/ well (1 mark each including use)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns4', 2, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS4b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on pipes and fittings.

a) Name three materials used for water pipes and give one advantage of each. (3 marks)', 'a) Galvanised iron (GI) pipes are strong and easy to thread and are common for small bores in hills, though they corrode with time. High-density polyethylene (HDPE) pipes are light, flexible, supplied in long coils and do not corrode, and they have fused or compression joints. Ductile iron pipes are very strong and long lasting for large mains and high pressures. PVC pipes are smooth, light and cheap for low-pressure lines.', null, '[{"point": "Three materials with an advantage each, e.g. GI (strong, small bores, threaded), HDPE/PE (flexible, light, long lengths, corrosion free), ductile iron (strong, long life), PVC (smooth, cheap) (1 mark each)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns5', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS5a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on pipes and fittings.

b) State the function of (i) an air valve and (ii) a scour valve in a pipeline. (2 marks)', 'b) (i) An air valve is fixed at the high points of a pipeline; it lets out the air that collects there (which would otherwise reduce the flow) and also admits air when the pipe is emptied, so that vacuum does not damage the pipe. (ii) A scour (wash-out) valve is fixed at the low points; it is opened to drain the pipe for repair and to flush out the silt and sediment that settle there.', null, '[{"point": "(i) air valve releases trapped air at high points (and admits air at vacuum) so that flow is not choked (1 mark); (ii) scour valve at low points drains the pipe and flushes out silt (1 mark)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns5', 2, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS5b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS5b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on water storage.

a) Why are service (distribution) reservoirs provided? Give three functions. (3 marks)', 'a) Service reservoirs (1) balance the uneven hourly demand against the steady rate at which water is treated or pumped, (2) provide the head that maintains pressure in the distribution system, and (3) store water for emergencies such as a pump failure, a pipe burst or a failure of the source, so that supply continues while repairs are made; they also allow pumps to be run at the most economical hours.', null, '[{"point": "Any three functions: balance the difference between supply and demand (equalising storage), maintain pressure in the distribution system, supply water in emergencies/ breakdown/ fire, allow the pumps and treatment to run at a steady rate (1 mark each)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns6', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS6a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS6a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS6a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS6a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on water storage.

b) Why is a fire reserve kept in a service reservoir? (2 marks)', 'b) A fire needs a very large flow for several hours, much more than the normal supply to the town can give. A fire reserve kept at the reservoir makes the water available immediately at the required pressure through the hydrants, without waiting for the source or pumps.', null, '[{"point": "A fire needs a large flow for a few hours which the normal supply cannot give; a reserve held at the reservoir makes it available at once (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns6', 2, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS6b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS6b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS6b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS6b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on distribution of water.

a) Compare the gravity and pumped systems of supply. (2 marks)', 'a) In a gravity system the source is at a higher level than the town, so water flows by gravity with no pumping: running cost is very low and the supply is reliable, which is why it is preferred in hilly areas such as Bhutan. In a pumped system, pumps lift the water, so electricity and standby pumps are needed and the running cost is higher, but it can serve places where no higher source exists.', null, '[{"point": "Gravity: source at higher level than the town, no power, cheap to run, reliable; pumped: needs power, pumps and standby, costs more to run (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns7', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS7a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS7a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS7a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS7a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on distribution of water.

b) Describe the grid-iron (interlaced) layout of distribution pipes and state two advantages over the dead-end system. (3 marks)', 'b) In the grid-iron (interlaced) layout the main pipes run along the principal roads and the branch pipes are connected to each other so that they form closed loops. Advantages over the dead-end (tree) system: water circulates and does not stagnate at pipe ends, so quality stays better; if one section is closed for repair, the other parts are still supplied from another direction; and pressure is more uniform and more water is available at a hydrant for fire-fighting. It needs more pipe and more valves, and the design is more difficult.', null, '[{"point": "Grid-iron: main pipes with branch pipes connected in a grid so water can reach any point from several directions (1 mark)", "marks": 1}, {"point": "Advantages: free circulation avoids stagnation; supply can continue if one section is shut; better pressure and fire flow (any two, 1 mark each)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns7', 2, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS7b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS7b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS7b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS7b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A septic tank is to be designed for a hostel of 25 persons. Sewage flow is 100 L per person per day, detention time is 24 hours, sludge accumulation is 30 L per person per year and the tank is desludged every 2 years. The liquid depth is 1.5 m and the length is three times the width.

a) Find the capacity needed for the liquid and for the sludge. (3 marks)', 'a) Liquid capacity = number of users x flow x detention = 25 x 100 L x 1 day = 2500 L = 2.5 m3. Sludge capacity = 25 x 30 L/year x 2 years = 1500 L = 1.5 m3. Total capacity = 2.5 + 1.5 = 4.0 m3.', null, '[{"point": "Liquid volume = 25 x 100 x 1 day = 2.5 m3 (1 mark)", "marks": 1}, {"point": "Sludge volume = 25 x 30 x 2/1000 = 1.5 m3; total 4.0 m3 (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns8', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS8a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS8a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS8a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS8a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A septic tank is to be designed for a hostel of 25 persons. Sewage flow is 100 L per person per day, detention time is 24 hours, sludge accumulation is 30 L per person per year and the tank is desludged every 2 years. The liquid depth is 1.5 m and the length is three times the width.

b) Find the length and width of the tank. (2 marks)', 'b) With a depth of 1.5 m the plan area is 4.0/1.5 = 2.67 m2. With L = 3B: 3B2 = 2.67, so B = 0.94 m and L = 2.82 m. A practical size is 3.0 m long and 1.0 m wide with a liquid depth of 1.5 m, plus about 0.3 m of free board. The effluent must be disposed of in a soak pit or soakage trench.', null, '[{"point": "Plan area = 4.0/1.5 = 2.67 m2; B = sqrt(2.67/3) = 0.94 m, L = 2.82 m (adopt 1.0 m x 3.0 m) (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns8', 2, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS8b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS8b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS8b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS8b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on sewerage.

a) State the purpose of manholes and two places where they are provided. (2 marks)', 'a) Manholes give access to a sewer for inspection, cleaning, testing and ventilation. They are provided at every change of direction, change of gradient or pipe size, at junctions of sewers, and at regular intervals on straight lengths so that the sewer can be rodded.', null, '[{"point": "Purpose: access for inspection, cleaning and ventilation; provided at change of direction, gradient or size, at junctions and at regular intervals along straight sewers (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns9', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS9a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS9a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS9a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS9a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on sewerage.

b) What is a drop manhole and when is it used? (2 marks)', 'b) A drop manhole is one in which a branch sewer enters at a level much higher than the main sewer; the sewage is led down a vertical pipe fixed outside or inside the manhole instead of falling freely, to avoid splashing, erosion and bad odour and to avoid a very steep branch.', null, '[{"point": "Drop manhole: incoming sewer enters at a high level and drops through a vertical pipe to the lower main sewer; used where the branch is much higher than the main (to avoid splashing and steep gradients) (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns9', 2, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS9b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS9b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS9b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS9b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on sewerage.

c) Name one sewer material. (1 mark)', 'c) Sewers are made of vitrified clay (stoneware), concrete, PVC or HDPE.', null, '[{"point": "One sewer material, e.g. stoneware (vitrified clay), concrete, PVC, HDPE, cast iron (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns9', 3, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS9c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS9c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A school has a roof catchment of 120 m2. The annual rainfall is 1800 mm and the runoff coefficient of the roof is 0.8.

a) Calculate the volume of rainwater that can be harvested in a year and per day on average. (3 marks)', 'a) Harvestable volume = roof area x rainfall depth x runoff coefficient = 120 m2 x 1.8 m x 0.8 = 172.8 m3 per year. Average per day = 172.8/365 = 0.473 m3 = about 473 litres.', null, '[{"point": "V = A x rainfall x C = 120 x 1.8 x 0.8 = 172.8 m3 per year (2 marks)", "marks": 2}, {"point": "Per day = 172.8/365 = 0.473 m3 = 473 L (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns10', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS10a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS10a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS10a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS10a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A school has a roof catchment of 120 m2. The annual rainfall is 1800 mm and the runoff coefficient of the roof is 0.8.

b) What size of tank is needed to supply 150 litres per day through a dry spell of 60 days? (2 marks)', 'b) The tank must hold the demand of the dry spell: 150 L/day x 60 days = 9000 L = 9 m3. A tank of about 10 m3 (with a first-flush diverter and a filter at the inlet) would be provided. Since rainfall is seasonal, the tank is usually sized on the dry-period demand rather than on the annual yield.', null, '[{"point": "Storage = 150 x 60 = 9000 L = 9 m3 (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns10', 2, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS10b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS10b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS10b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS10b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on rural water supply.

a) Why must a spring source be protected? (2 marks)', 'a) A spring is most often contaminated by surface runoff, animals and people near the eye of the spring. Protecting it keeps the water free from pathogens and pollution and preserves the natural yield of the spring.', null, '[{"point": "To keep out surface runoff, animals and people and so prevent contamination and keep a steady yield (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns11', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS11a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS11a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS11a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS11a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on rural water supply.

b) List the main parts of a spring protection (collection) chamber and the function of each. (3 marks)', 'b) A typical spring box has: (1) a diversion ditch and fence above the spring to keep surface water and animals away; (2) a collection chamber with a locked cover, built around the eye of the spring to collect all the flow; (3) a layer of clean gravel or a perforated inlet so that water enters the chamber but silt does not; (4) an outlet pipe, taken through the wall to the supply line, fitted with a valve; (5) an overflow pipe for surplus water at the top; and (6) a wash-out (drain) pipe at the bottom to clean the chamber, with a screened vent to let the air out.', null, '[{"point": "Parts, e.g. cut-off/ drain ditch above the spring and fence; collection chamber with a cover; screened inlet through gravel; outlet pipe, overflow pipe and wash-out pipe; ventilation (3 marks for three parts with functions)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns11', 2, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS11b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS11b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS11b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS11b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on hydrographs.

a) Sketch (describe) a flood hydrograph and name its main parts. (3 marks)', 'a) A flood hydrograph is a graph of discharge at a point on a stream against time during and after a storm. Its parts are the rising limb (discharge increases as runoff from the catchment reaches the stream), the crest or peak (maximum discharge), and the falling or recession limb (runoff decreases and the stream returns to base flow). The area under the curve above the separated base flow is the direct runoff volume; the time from the start of the rise to the peak is the time to peak and the total duration of direct runoff is the time base.', null, '[{"point": "Plot of discharge against time: rising limb, crest (peak), falling (recession) limb; base flow separated from direct runoff; time to peak, time base (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns12', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS12a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS12a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS12a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS12a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on hydrographs.

b) What is a unit hydrograph? State one assumption. (2 marks)', 'b) A unit hydrograph is the direct runoff hydrograph produced by 1 cm (unit depth) of effective rainfall of a given duration, spread uniformly over the whole catchment. It assumes that the response is linear (ordinates are proportional to rain depth and can be added) and that the catchment''s response does not change with time.', null, '[{"point": "Direct runoff hydrograph from 1 cm effective rainfall of a stated duration spread uniformly over the catchment (1 mark); assumption: linearity/ superposition or time-invariance or uniform rain (1 mark)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns12', 2, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS12b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS12b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS12b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS12b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A storm of 5 hours has rainfall in successive hours of 1.0, 2.5, 3.0, 2.0 and 0.5 cm. The direct runoff from the catchment is 5.0 cm.

a) What is the phi-index of the storm? (3 marks)', 'a) The phi-index is the constant rate of loss (infiltration and other losses) such that the rainfall in excess of it equals the observed direct runoff. Try phi between 0.5 and 1.0 cm/h: rain above phi in the first four hours gives (1.0 + 2.5 + 3.0 + 2.0) - 4 phi = 8.5 - 4 phi; setting this equal to 5.0 gives phi = 0.875 cm/h. Check: the fifth hour has only 0.5 cm, less than phi, so it contributes no runoff, and the first hour (1.0 cm) is above phi (so counted) - consistent. Therefore phi = 0.875 cm/h.', null, '[{"point": "Assume the first four hours exceed phi: (1.0 + 2.5 + 3.0 + 2.0) - 4 phi = 5.0, so phi = 0.875 cm/h; check that the fifth hour (0.5 cm) is below phi (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns13', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS13a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS13a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS13a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS13a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A storm of 5 hours has rainfall in successive hours of 1.0, 2.5, 3.0, 2.0 and 0.5 cm. The direct runoff from the catchment is 5.0 cm.

b) What is the use of the phi-index? (2 marks)', 'b) The phi-index converts a measured rainfall hyetograph into an effective rainfall hyetograph by subtracting the losses; the effective rainfall is then used with a unit hydrograph to calculate the direct runoff and flood hydrograph of the catchment.', null, '[{"point": "Use: estimates the effective rainfall of a storm (rain minus losses by infiltration and depression storage), which is needed to find direct runoff and the flood hydrograph (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns13', 2, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS13b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS13b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS13b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS13b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on dams.

a) Differentiate an embankment (earth-fill) dam from a gravity dam. (3 marks)', 'a) An embankment dam is built of compacted soil and rock fill with an impervious core; it can be built on relatively weak foundations and uses local materials, it is flexible and stable because of its weight and flat slopes, and it must never be overtopped; seepage through it is controlled by a core and filters. A gravity dam is built of concrete or masonry; it resists the water thrust by its own weight, needs a sound rock foundation, is rigid, and uplift under the base is the main concern; an overflow section can pass floods over its crest.', null, '[{"point": "Any three differences: material (soil/rock versus concrete/masonry); foundation (can be on weaker soil versus needs sound rock); how stability is obtained (weight and flat slopes versus weight of the section); seepage and phreatic line control (core, filters) versus uplift control; cost and construction (cheaper local materials, flexible versus rigid) (1 mark each)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns14', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS14a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS14a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS14a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS14a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on dams.

b) State two functions of a spillway. (2 marks)', 'b) A spillway passes the surplus water that cannot be stored (especially floods) safely to the river downstream without damaging the dam, thus protecting the dam from overtopping, and it keeps the reservoir below its maximum level.', null, '[{"point": "Spillway passes surplus flood water safely to the downstream river, protects the dam from overtopping and controls the reservoir level (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns14', 2, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS14b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS14b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS14b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS14b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on canal structures.

a) What is the function of a canal head regulator? (2 marks)', 'a) The head regulator is built at the start of a canal. It controls the amount of water that enters the canal from the river or reservoir, holds up the water level to the required height, closes the canal for repairs or during floods, and with a silt-excluder or silt-ejector helps to prevent sediment from entering the canal.', null, '[{"point": "Controls the discharge entering the canal from the river or reservoir, regulates water level, and shuts off the supply for repairs and floods; also helps keep silt out (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns15', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS15a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS15a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS15a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS15a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on canal structures.

b) What is a cross-drainage work? Name two types. (3 marks)', 'b) A cross-drainage work is a structure built where a canal meets a natural stream so that the two can cross without mixing. Types: an aqueduct (the canal is carried over the stream in a trough); a super-passage (the stream is carried over the canal); a siphon aqueduct and a canal siphon (the canal or stream passes under under pressure); and a level crossing (both meet at the same level with regulators).', null, '[{"point": "Structure that carries a canal across a natural drainage (stream) or the stream across the canal (1 mark)", "marks": 1}, {"point": "Two types, e.g. aqueduct, siphon aqueduct, super-passage, canal siphon, level crossing, inlet/ outlet (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns15', 2, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS15b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS15b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS15b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS15b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on irrigation methods.

a) Differentiate drip irrigation from sprinkler irrigation. (3 marks)', 'a) In drip irrigation water is supplied through small pipes with emitters (drippers) directly to the root zone of each plant, slowly and at low pressure; only a small part of the soil is wetted, so evaporation and percolation losses are small. In sprinkler irrigation water under higher pressure is sprayed into the air through nozzles and falls over the whole field like rain; it needs a pump or sufficient head, and it is affected by wind and evaporation.', null, '[{"point": "Drip: water applied slowly drop by drop at the root zone through emitters at low pressure; sprinkler: water sprayed through nozzles under higher pressure like rain over the field (3 marks including a difference in pressure/ wetted area/ cost)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns16', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS16a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS16a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS16a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS16a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on irrigation methods.

b) State two advantages of drip irrigation in hilly areas with scarce water. (2 marks)', 'b) In hilly areas drip systems can work with small flows from small springs or tanks and can be laid on steep slopes without levelling the land; they have a high efficiency, so the same water irrigates a larger area, and they reduce weed growth and soil erosion; fertiliser can also be applied through the system.', null, '[{"point": "Any two advantages: high efficiency (less loss), water saving, small flows from small sources, works on steep slopes, less weed growth, suits fertigation (1 mark each)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns16', 2, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS16b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS16b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS16b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS16b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A soil has a field capacity of 32% and a permanent wilting point of 15% (both by weight of dry soil). The dry bulk density is 1.35 g/cm3 and the root zone depth is 0.6 m. Irrigation is started when 50% of the available water is used.

a) Calculate the depth of available water in the root zone. (3 marks)', 'a) Available water = (FC - PWP) x (bulk density/density of water) x root depth = (0.32 - 0.15) x 1.35 x 600 mm = 137.7 mm.', null, '[{"point": "AW = (FC - PWP) x bulk density x depth = 0.17 x 1.35 x 600 = 137.7 mm (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns17', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS17a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS17a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS17a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS17a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A soil has a field capacity of 32% and a permanent wilting point of 15% (both by weight of dry soil). The dry bulk density is 1.35 g/cm3 and the root zone depth is 0.6 m. Irrigation is started when 50% of the available water is used.

b) If the crop uses 5 mm per day, find the irrigation interval. (2 marks)', 'b) Readily available water at 50% depletion = 0.5 x 137.7 = 68.9 mm. At a crop use of 5 mm/day the irrigation interval = 68.9/5 = 13.8 days, so irrigation is given about every 13 days (rounded down for safety), with a net depth of about 69 mm per application.', null, '[{"point": "Readily available = 0.5 x 137.7 = 68.9 mm; interval = 68.9/5 = 13.8, about 13 days (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns17', 2, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS17b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS17b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS17b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS17b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on non-revenue water.

a) What is non-revenue water (NRW)? (1 mark)', 'a) Non-revenue water is the part of the water entering the distribution system that is not billed, i.e. the system input minus the billed authorised consumption (including leakage, unbilled use and theft).', null, '[{"point": "Water put into the system for which no payment is received (system input minus billed authorised consumption) (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns18', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS18a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS18a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on non-revenue water.

b) Distinguish real losses from apparent losses and give two examples of each. (3 marks)', 'b) Real losses are physical losses of water from the system: leaks from pipes and joints and overflows from service reservoirs. Apparent losses are paper losses where the water is used but not recorded or paid for: meters that read low, illegal connections and errors in billing and data handling.', null, '[{"point": "Real (physical) losses: leaks from pipes, joints, reservoirs overflows; apparent (commercial) losses: meter under-registration, illegal connections, billing errors; two examples each (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns18', 2, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS18b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS18b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS18b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS18b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on non-revenue water.

c) State one method to reduce leakage. (1 mark)', 'c) Leakage is reduced by active leak detection and prompt repair, by lowering the excess pressure with pressure-reducing valves, by replacing old pipes and by dividing the network into metered districts to see where the losses occur.', null, '[{"point": "Leak detection and repair, pressure management, pipe replacement, district metering, quick repair of bursts (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns18', 3, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS18c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS18c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on estimating.

a) Name and explain three types of estimates. (3 marks)', 'a) (1) A preliminary (approximate) estimate is a rough estimate made from past cost per unit (per metre of pipe, per household, per cubic metre of storage) to get administrative approval for a scheme. (2) A detailed estimate is prepared item by item from drawings, with measured quantities, rates and the total cost; it is the basis of technical sanction and tender. (3) A revised (or supplementary) estimate is prepared when the sanctioned amount is likely to be exceeded or additional work is required.', null, '[{"point": "Three types, e.g. preliminary (approximate) estimate - quick estimate for sanction using plinth area/ unit cost; detailed estimate - item-wise quantities and rates; revised estimate; supplementary estimate; annual repair estimate (1 mark each)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns19', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS19a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS19a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS19a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS19a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on estimating.

b) What is a rate analysis? (2 marks)', 'b) A rate analysis is the calculation of the cost of one unit of an item (for example one cubic metre of concrete) from the quantities of materials, the labour and the machine time needed, each at its rate, plus contractor''s overheads and profit.', null, '[{"point": "Working out the cost of one unit of an item of work from the quantities of materials, labour and machine hours with their rates plus overheads and profit (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns19', 2, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS19b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS19b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS19b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS19b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on rate analysis. For 1 m3 of 1:2:4 cement concrete the dry volume of materials is taken as 1.54 m3 (with the usual allowance for voids and wastage). Take the density of cement as 1440 kg/m3 and the weight of one bag as 50 kg.

a) Find the volumes of cement, sand and coarse aggregate for 1 m3 of concrete. (3 marks)', 'a) In a 1:2:4 mix the total number of parts is 7. Dry volume = 1.54 m3, so cement = 1.54 x 1/7 = 0.22 m3, sand = 1.54 x 2/7 = 0.44 m3 and coarse aggregate = 1.54 x 4/7 = 0.88 m3.', null, '[{"point": "Sum of proportions = 1 + 2 + 4 = 7; cement = 1.54/7 = 0.22 m3; sand = 0.44 m3; aggregate = 0.88 m3 (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns20', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS20a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS20a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS20a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS20a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on rate analysis. For 1 m3 of 1:2:4 cement concrete the dry volume of materials is taken as 1.54 m3 (with the usual allowance for voids and wastage). Take the density of cement as 1440 kg/m3 and the weight of one bag as 50 kg.

b) Find the number of cement bags. (2 marks)', 'b) Weight of cement = 0.22 m3 x 1440 kg/m3 = 316.8 kg; number of bags = 316.8/50 = 6.34 bags (about 6.3 bags per cubic metre).', null, '[{"point": "Cement = 0.22 x 1440 = 316.8 kg = 6.34 bags (about 6.3 bags) (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns20', 2, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS20b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS20b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS20b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS20b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Water at a velocity of 0.8 m/s flows through a 50 mm diameter pipe. The kinematic viscosity of the water is 1.0 x 10^-6 m2/s.

a) Find the Reynolds number and state the type of flow. (3 marks)', 'a) Re = v D/nu = 0.8 x 0.05/(1.0 x 10^-6) = 40 000. For flow in a pipe, Re below about 2000 is laminar, above about 4000 is turbulent, with a transition between them; at Re = 40 000 the flow is fully turbulent, as in nearly all water supply pipes.', null, '[{"point": "Re = v D/nu = 0.8 x 0.05/(1.0 x 10^-6) = 40 000; turbulent (Re above about 4000) (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns21', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS21a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS21a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS21a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS21a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Water at a velocity of 0.8 m/s flows through a 50 mm diameter pipe. The kinematic viscosity of the water is 1.0 x 10^-6 m2/s.

b) What velocity would give a Reynolds number of 2000 in the same pipe? (2 marks)', 'b) For Re = 2000: v = Re x nu/D = 2000 x 1.0 x 10^-6/0.05 = 0.04 m/s. Flow at such a low velocity (4 cm/s) is rare in water mains.', null, '[{"point": "v = Re nu/D = 2000 x 1.0 x 10^-6/0.05 = 0.04 m/s (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns21', 2, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS21b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS21b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS21b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS21b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on pressure.

a) State Pascal''s law. (1 mark)', 'a) Pascal''s law: the pressure applied to a fluid at rest in a closed container is transmitted undiminished to every point of the fluid and to the walls of the container, and pressure at a point acts equally in all directions.', null, '[{"point": "Pressure applied to a confined fluid at rest is transmitted equally in all directions (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns22', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS22a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS22a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on pressure.

b) Find the gauge pressure, in kPa and in metres of water, at a depth of 12 m below the surface of a water tank (unit weight of water 9.81 kN/m3). (2 marks)', 'b) p = w h = 9.81 kN/m3 x 12 m = 117.7 kN/m2 = 117.7 kPa, which is a head of 12 m of water.', null, '[{"point": "p = w h = 9.81 x 12 = 117.7 kPa = 12 m of water (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns22', 2, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS22b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS22b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS22b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS22b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on pressure.

c) What is the total force on the horizontal base of a tank 4 m x 3 m holding 2 m depth of water? (2 marks)', 'c) The pressure on the base is uniform: p = 9.81 x 2 = 19.62 kPa; area = 4 x 3 = 12 m2; force F = 19.62 x 12 = 235.4 kN (equal to the weight of the water, since the sides are vertical).', null, '[{"point": "F = w h A = 9.81 x 2 x 12 = 235.4 kN (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns22', 3, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS22c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS22c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS22c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS22c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Bernoulli''s theorem.

a) State Bernoulli''s theorem for a steady flow of an ideal incompressible fluid. (2 marks)', 'a) For steady flow of an ideal (frictionless) incompressible fluid, the total energy per unit weight is constant along a streamline: p/w + v^2/(2g) + z = constant, where p/w is the pressure head, v^2/2g the velocity (kinetic) head and z the elevation head above a datum.', null, '[{"point": "Along a streamline the sum of pressure head, velocity head and elevation (datum) head is constant: p/w + v2/2g + z = constant (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns23', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS23a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS23a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS23a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS23a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Bernoulli''s theorem.

b) State three assumptions made. (3 marks)', 'b) The assumptions are: (1) the flow is steady, i.e. the velocity and pressure at a point do not change with time; (2) the fluid is incompressible; (3) the fluid has no viscosity so there is no friction loss; and the equation is applied along a single streamline with no energy added or taken out between the two points by pumps or turbines. For real fluids, head loss terms are added.', null, '[{"point": "Any three assumptions: flow is steady; fluid incompressible; non-viscous (no friction/ energy loss); flow along a streamline; no energy added or removed (pump/ turbine) (1 mark each)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns23', 2, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS23b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS23b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS23b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS23b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A float is used to measure the flow of a stream. It travels 30 m in 33 s at the surface in mid-stream. The average cross-sectional area of the stream at this reach is 8.4 m2.

a) Find the surface velocity and the discharge, taking the ratio of mean velocity to surface velocity as 0.85. (3 marks)', 'a) Surface velocity = distance/time = 30/33 = 0.909 m/s. The mean velocity of the section is smaller than the surface velocity, so v mean = 0.85 x 0.909 = 0.773 m/s. Discharge Q = A v = 8.4 x 0.773 = 6.49 m3/s.', null, '[{"point": "Surface velocity = 30/33 = 0.909 m/s (1 mark)", "marks": 1}, {"point": "Mean velocity = 0.85 x 0.909 = 0.773 m/s; Q = A v = 8.4 x 0.773 = 6.49 m3/s (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns24', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS24a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS24a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS24a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS24a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A float is used to measure the flow of a stream. It travels 30 m in 33 s at the surface in mid-stream. The average cross-sectional area of the stream at this reach is 8.4 m2.

b) Name two instruments (other than floats) for measuring stream flow. (2 marks)', 'b) Better accuracy is obtained with a current meter (a rotating-cup or propeller meter used at several points of the section), an acoustic Doppler current profiler, a salt-dilution (chemical gauging) test for small turbulent streams, or a calibrated weir or flume.', null, '[{"point": "Two instruments, e.g. current meter, acoustic Doppler profiler (ADCP), weir/ flume, salt dilution, pitot (1 mark each)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns24', 2, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS24b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS24b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS24b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS24b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A standard pan at a lake shows an evaporation of 8.4 mm per day. The pan coefficient is 0.70. The lake has a surface area of 12 km2.

a) Find the lake evaporation per day in mm. (2 marks)', 'a) Lake evaporation = pan coefficient x pan evaporation = 0.70 x 8.4 = 5.88 mm per day.', null, '[{"point": "E lake = pan coefficient x pan evaporation = 0.70 x 8.4 = 5.88 mm/day (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns25', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS25a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS25a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS25a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS25a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A standard pan at a lake shows an evaporation of 8.4 mm per day. The pan coefficient is 0.70. The lake has a surface area of 12 km2.

b) Find the volume of water lost from the lake per day. (2 marks)', 'b) Volume lost = depth x area = 0.00588 m x 12 x 10^6 m2 = 70 560 m3 per day.', null, '[{"point": "V = 0.00588 m x 12 x 10^6 m2 = 70 560 m3/day (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns25', 2, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS25b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS25b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS25b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS25b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A standard pan at a lake shows an evaporation of 8.4 mm per day. The pan coefficient is 0.70. The lake has a surface area of 12 km2.

c) Name one method of reducing evaporation from reservoirs. (1 mark)', 'c) Evaporation can be reduced by planting wind-breaks around the reservoir, by constructing reservoirs that are deep with a small surface area, or in special cases by a thin layer of a chemical film (such as a fatty alcohol) on the water surface.', null, '[{"point": "One method, e.g. monomolecular film, wind breaks/ trees, reducing surface area to depth ratio, shading (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns25', 3, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS25c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS25c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on groundwater.

a) Differentiate a dug well from a tube well. (2 marks)', 'a) A dug well is a large-diameter (1 to 6 m) open excavation, usually lined, taking water from a shallow unconfined aquifer; its depth is limited and the yield is low, and it is open to contamination. A tube well is a small-diameter pipe drilled to a considerable depth with a screen opposite the aquifer, and it draws a large yield from deep confined or unconfined aquifers with a pump; it is better protected from pollution.', null, '[{"point": "Dug well: large-diameter open well dug by hand, shallow, in unconfined aquifer, low yield; tube well: small-diameter bored well with a screen, deep, high yield, pumped (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns26', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS26a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS26a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS26a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS26a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on groundwater.

b) Define specific yield and specific retention of an aquifer. (3 marks)', 'b) The specific yield of an aquifer is the volume of water that will drain out by gravity from a unit volume of saturated material; the specific retention is the volume that is retained against gravity by molecular attraction and surface tension. Porosity is the sum of the two: n = Sy + Sr.', null, '[{"point": "Specific yield = volume of water that drains by gravity per unit volume of saturated aquifer (1.5 mark); specific retention = volume held against gravity (1 mark); porosity = Sy + Sr (0.5 mark)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns26', 2, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS26b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS26b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS26b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS26b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on wastewater treatment.

a) Differentiate BOD from COD. (2 marks)', 'a) BOD (biochemical oxygen demand) is the amount of dissolved oxygen consumed by micro-organisms in decomposing the biodegradable organic matter in a water sample, normally measured over 5 days at 20 C. COD (chemical oxygen demand) is the amount of oxygen needed to oxidise all the organic (and some inorganic) matter chemically with a strong oxidant such as potassium dichromate; it takes a few hours, and COD is greater than or equal to BOD.', null, '[{"point": "BOD: oxygen used by microbes to break down biodegradable organic matter in a set time (5 days at 20 C); COD: oxygen needed to chemically oxidise all organic matter (dichromate) in a few hours; COD is higher (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns27', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS27a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS27a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS27a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS27a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on wastewater treatment.

b) An activated sludge tank of 800 m3 receives 2000 m3/day of sewage with BOD5 of 200 mg/L. The mixed liquor suspended solids (MLSS) is 2500 mg/L. Find the food to microorganism ratio (F/M). (3 marks)', 'b) F/M = (Q x S0)/(V x X) = (2000 m3/day x 200 g/m3)/(800 m3 x 2500 g/m3) = 400 000/2 000 000 = 0.20 per day.', null, '[{"point": "F/M = Q x BOD/(V x MLSS) = 2000 x 200/(800 x 2500) (2 marks)", "marks": 2}, {"point": "= 0.20 per day (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns27', 2, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS27b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS27b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS27b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS27b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on pipeline surges.

a) What is water hammer and how does it arise? (2 marks)', 'a) Water hammer is a pressure wave set up in a pipeline when the flow is suddenly stopped or changed, for example by closing a valve quickly or by a pump tripping. The moving water has momentum; when it is stopped, its kinetic energy is converted into a sharp pressure rise that travels along the pipe as a wave, followed by low-pressure waves that may cause column separation. It can burst pipes and damage fittings and pumps.', null, '[{"point": "Sudden rise and fall of pressure in a pipe when the velocity is changed rapidly (e.g. a valve closed suddenly or pump trip), caused by the sudden stopping of the water''s momentum (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns28', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS28a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS28a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS28a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS28a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on pipeline surges.

b) Give three measures to reduce its effect. (3 marks)', 'b) Measures: (1) close and open valves slowly; (2) fit a surge tank or an air vessel near the pump or at a high point to absorb the pressure changes; (3) fit pressure-relief or air-release valves; (4) add a flywheel to the pump so that it slows gradually; and design the pipe class for the surge pressure.', null, '[{"point": "Any three: close valves slowly, surge tank/ air vessel, pressure relief valve, flywheel on pump, non-return valve with bypass, avoid sudden pump stop, use pipes of higher pressure class (1 mark each)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns28', 2, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS28b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS28b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS28b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS28b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on disinfection.

a) A service reservoir of 500 m3 is to be disinfected with chlorine at a dose of 2 mg/L. Find the mass of chlorine required. (2 marks)', 'a) Mass = volume x dose = 500 m3 x 2 g/m3 = 1000 g = 1.0 kg of available chlorine. If bleaching powder with 33% available chlorine is used, about 3.0 kg of powder is needed.', null, '[{"point": "500 m3 x 2 g/m3 = 1000 g = 1.0 kg of chlorine (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: WHO, Guidelines for drinking-water quality, 4th edition incorporating the 1st addendum https://www.who.int/publications/i/item/9789241549950 ; WHO treatment methods annex https://www.who.int/docs/default-source/wash-documents/wash-chemicals/treatment-methods-and-performance.pdf"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns29', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS29a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS29a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS29a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS29a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on disinfection.

b) State the free residual chlorine and contact time that WHO advises for effective disinfection at a pH below 8. (2 marks)', 'b) WHO advises, for effective disinfection with chlorine, a free chlorine residual of at least 0.5 mg/L after a minimum contact time of 30 minutes at a pH below 8.', null, '[{"point": "At least 0.5 mg/L free chlorine after at least 30 minutes of contact (pH below 8) (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: WHO, Guidelines for drinking-water quality, 4th edition incorporating the 1st addendum https://www.who.int/publications/i/item/9789241549950 ; WHO treatment methods annex https://www.who.int/docs/default-source/wash-documents/wash-chemicals/treatment-methods-and-performance.pdf"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns29', 2, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS29b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS29b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS29b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS29b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on disinfection.

c) Why should the turbidity of the water be low before chlorination? (1 mark)', 'c) Suspended particles protect micro-organisms from the disinfectant and also react with chlorine, using up the dose; so the water is filtered first and its turbidity should preferably be below 1 NTU (and not more than 5 NTU).', null, '[{"point": "Particles shield microbes from chlorine and use up chlorine; ideally turbidity below 1 NTU (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: WHO, Guidelines for drinking-water quality, 4th edition incorporating the 1st addendum https://www.who.int/publications/i/item/9789241549950 ; WHO treatment methods annex https://www.who.int/docs/default-source/wash-documents/wash-chemicals/treatment-methods-and-performance.pdf"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns29', 3, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS29c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS29c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on open channels.

a) Define hydraulic radius and calculate it for a rectangular channel 2 m wide carrying water 1 m deep. (3 marks)', 'a) The hydraulic radius R is the cross-sectional area of flow divided by the wetted perimeter (the length of the channel boundary in contact with water). For the rectangular channel A = 2 x 1 = 2 m2, P = 2 + 1 + 1 = 4 m (the free surface is not counted), so R = 2/4 = 0.5 m.', null, '[{"point": "Hydraulic radius = flow area/wetted perimeter (1 mark); A = 2 m2, P = 2 + 2 x 1 = 4 m, R = 0.5 m (2 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns30', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS30a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS30a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS30a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS30a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on open channels.

b) State two reasons for lining an irrigation canal. (2 marks)', 'b) Lining reduces seepage losses, so more water reaches the fields and nearby land is not waterlogged; it also resists erosion, prevents weed growth and permits higher velocity (a smaller section) with lower maintenance cost.', null, '[{"point": "Any two: reduces seepage loss, prevents erosion and weed growth, allows higher velocity and smaller section, lowers maintenance, avoids waterlogging (1 mark each)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-ns30', 2, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NS30b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS30b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS30b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS30b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A sluice gate of a small irrigation tank. A vertical rectangular gate 1.5 m wide and 2.0 m high is hinged along its top edge, which lies 1.0 m below the free surface of the water on one side; the other side is dry. Take the unit weight of water as 9.81 kN/m3. Find (i) the total hydrostatic force on the gate, (ii) the depth of its centre of pressure below the free surface, and (iii) the moment of the water force about the hinge. (10 marks)', '(i) The centroid of the gate is at h-bar = 1.0 + 2.0/2 = 2.00 m below the surface and its area is A = 1.5 x 2.0 = 3.00 m2, so the force is F = w A h-bar = 9.81 x 3.00 x 2.00 = 58.9 kN, acting normal to the gate. (ii) The second moment of area about the centroidal horizontal axis is I = b h^3/12 = 1.000 m4. The centre of pressure lies below the centroid: h-cp = h-bar + I/(A h-bar) = 2.00 + 1.000/(3.00 x 2.00) = 2.167 m below the free surface. (iii) The lever arm about the top hinge is h-cp - 1.0 = 1.167 m, so the moment is 58.9 x 1.167 = 68.7 kN m; this must be balanced by the opening or closing force at the gate.', null, '[{"point": "(i) F = w A h-bar = 9.81 x 3.00 x 2.00 = 58.9 kN", "marks": 3.5}, {"point": "(ii) I = b h^3/12 = 1.000 m4; h-cp = h-bar + I/(A h-bar) = 2.167 m", "marks": 3.5}, {"point": "(iii) moment about the hinge = F x (h-cp - 1.0) = 58.9 x 1.167 = 68.7 kN m", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case1', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC1Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

The wall of a settling chamber has an inspection hatch. A vertical rectangular hatch 0.9 m wide and 1.2 m high is hinged along its top edge, which lies 2.5 m below the free surface of the water on one side; the other side is dry. Take the unit weight of water as 9.81 kN/m3. Find (i) the total hydrostatic force on the hatch, (ii) the depth of its centre of pressure below the free surface, and (iii) the moment of the water force about the hinge. (10 marks)', '(i) The centroid of the hatch is at h-bar = 2.5 + 1.2/2 = 3.10 m below the surface and its area is A = 0.9 x 1.2 = 1.08 m2, so the force is F = w A h-bar = 9.81 x 1.08 x 3.10 = 32.8 kN, acting normal to the hatch. (ii) The second moment of area about the centroidal horizontal axis is I = b h^3/12 = 0.130 m4. The centre of pressure lies below the centroid: h-cp = h-bar + I/(A h-bar) = 3.10 + 0.130/(1.08 x 3.10) = 3.139 m below the free surface. (iii) The lever arm about the top hinge is h-cp - 2.5 = 0.639 m, so the moment is 32.8 x 0.639 = 21.0 kN m; this must be balanced by the opening or closing force at the gate.', null, '[{"point": "(i) F = w A h-bar = 9.81 x 1.08 x 3.10 = 32.8 kN", "marks": 3.5}, {"point": "(ii) I = b h^3/12 = 0.130 m4; h-cp = h-bar + I/(A h-bar) = 3.139 m", "marks": 3.5}, {"point": "(iii) moment about the hinge = F x (h-cp - 2.5) = 32.8 x 0.639 = 21.0 kN m", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case2', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC2Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A town supply scheme. Water is pumped at 90 L/s through a rising main 1800 m long and 300 mm in diameter (Darcy friction factor f = 0.022) to a tank whose water level is 46 m above the pump sump. Neglect minor losses. Find (i) the velocity in the main, (ii) the friction head loss by the Darcy-Weisbach equation, and (iii) the power input to the pump motor if the overall efficiency is 65%. (10 marks)', '(i) Area of the pipe A = pi x 0.3^2/4 = 0.0707 m2; velocity v = Q/A = 0.09/0.0707 = 1.27 m/s. (ii) Darcy-Weisbach: hf = f L v2/(2 g D) = 0.022 x 1800 x 1.27^2/(2 x 9.81 x 0.3) = 10.91 m. (iii) The pump must lift the water 46 m and overcome friction, so the total head is H = 46 + 10.91 = 56.91 m. Power input P = w Q H/eta = 9.81 x 0.09 x 56.91/0.65 = 77.3 kW. A motor of the next higher standard rating would be selected.', null, '[{"point": "(i) v = Q/A = 0.09/0.0707 = 1.27 m/s", "marks": 2.5}, {"point": "(ii) hf = f L v2/(2 g D) = 10.91 m", "marks": 3.5}, {"point": "(iii) total head = 46 + 10.91 = 56.91 m; P = w Q H/eta = 77.3 kW", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case3', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC3Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC3Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A village supply from a spring-fed tank. A gravity main 2400 m long and 150 mm in diameter (new, C = 130) carries 12 L/s. The Hazen-Williams equation in SI units is hf = 10.67 L Q^1.852 / (C^1.852 D^4.87), with Q in m3/s. The energy level at the start is 118 m and the pipe end is at level 62 m. Find (i) the friction head loss, (ii) the residual pressure head at the end, and (iii) the head loss after some years when C falls to 100. (10 marks)', '(i) hf = 10.67 L Q^1.852/(C^1.852 D^4.87) = 10.67 x 2400 x 0.012^1.852/(130^1.852 x 0.15^4.87) = 8.88 m. (ii) Residual pressure head at the end = (energy level at start - hf) - end level = 118 - 8.88 - 62 = 47.12 m of water, which must meet the minimum residual head required at the tap or tank. (iii) After ageing (C = 100) hf = 14.44 m, an increase of 63%, so the residual head falls to 41.56 m; the design should allow for this loss of capacity by flushing, scraping or choosing a larger pipe.', null, '[{"point": "(i) hf = 10.67 x 2400 x 0.012^1.852 /(130^1.852 x 0.15^4.87) = 8.88 m", "marks": 4}, {"point": "(ii) residual head = 118 - 8.88 - 62 = 47.12 m", "marks": 3}, {"point": "(iii) with C = 100: hf = 14.44 m, i.e. 63% more; residual 41.56 m", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case4', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC4Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC4Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC4Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC4Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A town has an old and a new main on the same route. 2 pipes join the same two points: pipe 1 (D = 250 mm, L = 1200 m); pipe 2 (D = 200 mm, L = 900 m). The total flow is 140 L/s and the friction factor is f = 0.02 for all pipes (ignore minor losses; use hf = 8 f L Q^2/(pi^2 g D^5)). Find (i) the head loss between the two points, (ii) the flow in each pipe, and (iii) comment on how the flow divides. (10 marks)', 'For parallel pipes the head loss h is common and Q = Q1 + Q2 + ... For each pipe h = 8 f L Q^2/(pi^2 g D^5), so Qi = ci x sqrt(h) where ci = sqrt(pi^2 g Di^5/(8 f Li)). The constants are c1 = 0.02219, c2 = 0.01467. Then sqrt(h) = 0.14/0.03686, giving h = 14.43 m. Flows: Q1 = 84.3 L/s, Q2 = 55.7 L/s. The pipe with the larger diameter and shorter length takes the bigger share because Q is proportional to sqrt(D^5/L); the result also shows why laying a second pipe beside an old one raises capacity less than proportionally to its area.', null, '[{"point": "Principle: head loss is the same in all parallel pipes and the flows add up to the total", "marks": 2}, {"point": "(i) head loss h = (Q / sum of sqrt(pi^2 g D^5/(8 f L)))2 = 14.43 m", "marks": 3.5}, {"point": "(ii) Q1 = 84.3 L/s, Q2 = 55.7 L/s", "marks": 3}, {"point": "(iii) larger, shorter pipe carries more; flow in a pipe is proportional to the square root of D^5/L", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case5', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC5Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC5Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC5Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC5Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A treatment plant is fed through three parallel mains. 3 pipes join the same two points: pipe 1 (D = 300 mm, L = 800 m); pipe 2 (D = 200 mm, L = 800 m); pipe 3 (D = 150 mm, L = 600 m). The total flow is 200 L/s and the friction factor is f = 0.025 for all pipes (ignore minor losses; use hf = 8 f L Q^2/(pi^2 g D^5)). Find (i) the head loss between the two points, (ii) the flow in each pipe, and (iii) comment on how the flow divides. (10 marks)', 'For parallel pipes the head loss h is common and Q = Q1 + Q2 + ... For each pipe h = 8 f L Q^2/(pi^2 g D^5), so Qi = ci x sqrt(h) where ci = sqrt(pi^2 g Di^5/(8 f Li)). The constants are c1 = 0.03835, c2 = 0.01392, c3 = 0.00783. Then sqrt(h) = 0.2/0.06009, giving h = 11.08 m. Flows: Q1 = 127.6 L/s, Q2 = 46.3 L/s, Q3 = 26.1 L/s. The pipe with the larger diameter and shorter length takes the bigger share because Q is proportional to sqrt(D^5/L); the result also shows why laying a second pipe beside an old one raises capacity less than proportionally to its area.', null, '[{"point": "Principle: head loss is the same in all parallel pipes and the flows add up to the total", "marks": 2}, {"point": "(i) head loss h = (Q / sum of sqrt(pi^2 g D^5/(8 f L)))2 = 11.08 m", "marks": 3.5}, {"point": "(ii) Q1 = 127.6 L/s, Q2 = 46.3 L/s, Q3 = 26.1 L/s", "marks": 3}, {"point": "(iii) larger, shorter pipe carries more; flow in a pipe is proportional to the square root of D^5/L", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case6', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC6Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC6Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC6Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC6Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

The designer of a concrete-lined irrigation channel in a paddy valley wants to know the flow regime before fixing the freeboard and the check structures. A rectangular channel 3.0 m wide carries 9.0 m3/s. Find (i) the critical depth and critical velocity, (ii) the minimum specific energy, and (iii) the Froude number and type of flow when the depth is 2.0 m, together with the specific energy at that depth. (10 marks)', '(i) Discharge per metre width q = 9.0/3.0 = 3.000 m2/s. For a rectangular channel yc = (q^2/g)^(1/3) = (3.000^2/9.81)^(1/3) = 0.972 m and vc = sqrt(g yc) = 3.09 m/s. (ii) At critical flow the specific energy is minimum: Emin = 1.5 yc = 1.458 m. (iii) At y = 2.0 m the velocity is 3.000/2.0 = 1.500 m/s; Fr = v/sqrt(g y) = 0.34, so the flow is subcritical (tranquil) because the depth is greater than the critical depth. Specific energy E = y + v2/2g = 2.0 + 0.115 = 2.115 m, which is above the minimum value.', null, '[{"point": "(i) q = 3.000 m2/s; yc = (q^2/g)^(1/3) = 0.972 m; vc = sqrt(g yc) = 3.09 m/s", "marks": 3.5}, {"point": "(ii) Emin = 1.5 yc = 1.458 m", "marks": 2}, {"point": "(iii) v = 1.500 m/s; Fr = 0.34 - subcritical (tranquil); E = 2.115 m", "marks": 4.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case7', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC7Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC7Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC7Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC7Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

Below the gate of a power-channel forebay the water enters a steep chute, and the engineer must know whether the flow is rapid or tranquil. A rectangular channel 2.0 m wide carries 6.4 m3/s. Find (i) the critical depth and critical velocity, (ii) the minimum specific energy, and (iii) the Froude number and type of flow when the depth is 0.55 m, together with the specific energy at that depth. (10 marks)', '(i) Discharge per metre width q = 6.4/2.0 = 3.200 m2/s. For a rectangular channel yc = (q^2/g)^(1/3) = (3.200^2/9.81)^(1/3) = 1.014 m and vc = sqrt(g yc) = 3.15 m/s. (ii) At critical flow the specific energy is minimum: Emin = 1.5 yc = 1.522 m. (iii) At y = 0.55 m the velocity is 3.200/0.55 = 5.818 m/s; Fr = v/sqrt(g y) = 2.50, so the flow is supercritical (rapid) because the depth is less than the critical depth. Specific energy E = y + v2/2g = 0.55 + 1.725 = 2.275 m, which is above the minimum value.', null, '[{"point": "(i) q = 3.200 m2/s; yc = (q^2/g)^(1/3) = 1.014 m; vc = sqrt(g yc) = 3.15 m/s", "marks": 3.5}, {"point": "(ii) Emin = 1.5 yc = 1.522 m", "marks": 2}, {"point": "(iii) v = 5.818 m/s; Fr = 2.50 - supercritical (rapid); E = 2.275 m", "marks": 4.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case8', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC8Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC8Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC8Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC8Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

Below a diversion weir. A rectangular channel 4.0 m wide carries 12.0 m3/s. Water leaves a sluice gate at a depth of 0.6 m and a hydraulic jump forms downstream. Find (i) the Froude number before the jump, (ii) the sequent (downstream) depth and velocity, and (iii) the energy loss in the jump and the power dissipated. (10 marks)', '(i) q = 12.0/4.0 = 3.000 m2/s; v1 = q/y1 = 5.00 m/s; Fr1 = v1/sqrt(g y1) = 2.06 (greater than 1, so a jump is possible). (ii) Sequent depth y^2 = (y1/2)(sqrt(1 + 8 Fr1^2) - 1) = 1.474 m; v2 = q/y^2 = 2.03 m/s. (iii) Energy loss dE = (y^2 - y1)^3/(4 y1 y^2) = 0.189 m of water; power dissipated = w Q dE = 9.81 x 12.0 x 0.189 = 22.2 kW. This energy is turned into turbulence and heat in the stilling basin, which is why a jump is used to protect the downstream bed.', null, '[{"point": "(i) v1 = 5.00 m/s; Fr1 = 2.06", "marks": 2.5}, {"point": "(ii) y^2 = y1/2 (sqrt(1 + 8 Fr1^2) - 1) = 1.474 m; v2 = 2.03 m/s", "marks": 4}, {"point": "(iii) dE = (y^2 - y1)^3/(4 y1 y^2) = 0.189 m; power = w Q dE = 22.2 kW", "marks": 3.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case9', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC9Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC9Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC9Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC9Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

At the foot of a drop structure in a canal. A rectangular channel 2.5 m wide carries 5.0 m3/s. Water leaves a sluice gate at a depth of 0.45 m and a hydraulic jump forms downstream. Find (i) the Froude number before the jump, (ii) the sequent (downstream) depth and velocity, and (iii) the energy loss in the jump and the power dissipated. (10 marks)', '(i) q = 5.0/2.5 = 2.000 m2/s; v1 = q/y1 = 4.44 m/s; Fr1 = v1/sqrt(g y1) = 2.12 (greater than 1, so a jump is possible). (ii) Sequent depth y^2 = (y1/2)(sqrt(1 + 8 Fr1^2) - 1) = 1.140 m; v2 = q/y^2 = 1.75 m/s. (iii) Energy loss dE = (y^2 - y1)^3/(4 y1 y^2) = 0.160 m of water; power dissipated = w Q dE = 9.81 x 5.0 x 0.160 = 7.8 kW. This energy is turned into turbulence and heat in the stilling basin, which is why a jump is used to protect the downstream bed.', null, '[{"point": "(i) v1 = 4.44 m/s; Fr1 = 2.12", "marks": 2.5}, {"point": "(ii) y^2 = y1/2 (sqrt(1 + 8 Fr1^2) - 1) = 1.140 m; v2 = 1.75 m/s", "marks": 4}, {"point": "(iii) dE = (y^2 - y1)^3/(4 y1 y^2) = 0.160 m; power = w Q dE = 7.8 kW", "marks": 3.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case10', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC10Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC10Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC10Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC10Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A new irrigation channel in a valley. A trapezoidal earth channel with bottom width 3.0 m and side slopes 1.5H : 1V is laid at a slope of 1 in 2500 (Manning n = 0.025). It must carry 6.0 m3/s. By trial find (i) the normal depth, (ii) the mean velocity, and (iii) the Froude number, and say whether the velocity is safe against erosion if the permissible velocity is 1.0 m/s. (10 marks)', 'Q = (1/n) A R^(2/3) S^(1/2) with A = (b + z y) y and P = b + 2 y sqrt(1 + z^2). Trying depths: the discharge is 4.89 m3/s at y = 1.346 m, 7.23 m3/s at y = 1.646 m, and equals 6.0 m3/s at y = 1.496 m. At this depth A = 7.846 m2, P = 8.394 m and R = 0.935 m. Velocity v = Q/A = 0.765 m/s. Top width T = 7.49 m, so Fr = v/sqrt(g A/T) = 0.24, which is less than 1: the flow is subcritical. The velocity is below the permissible 1.0 m/s, so the section is safe against erosion.', null, '[{"point": "Manning: Q = (1/n) A R^(2/3) S^(1/2) solved by trial for depth", "marks": 2}, {"point": "(i) y = 1.496 m (A = 7.846 m2, P = 8.394 m, R = 0.935 m)", "marks": 3.5}, {"point": "(ii) v = Q/A = 0.765 m/s", "marks": 2}, {"point": "(iii) Fr = v/sqrt(g A/T) = 0.24 (subcritical); v <= 1.0 m/s so the channel is safe", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case11', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC11Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC11Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC11Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC11Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A drainage channel for a stream diversion. A trapezoidal earth channel with bottom width 2.0 m and side slopes 2.0H : 1V is laid at a slope of 1 in 1500 (Manning n = 0.03). It must carry 3.5 m3/s. By trial find (i) the normal depth, (ii) the mean velocity, and (iii) the Froude number, and say whether the velocity is safe against erosion if the permissible velocity is 1.0 m/s. (10 marks)', 'Q = (1/n) A R^(2/3) S^(1/2) with A = (b + z y) y and P = b + 2 y sqrt(1 + z^2). Trying depths: the discharge is 2.81 m3/s at y = 1.060 m, 4.27 m3/s at y = 1.296 m, and equals 3.5 m3/s at y = 1.178 m. At this depth A = 5.130 m2, P = 7.267 m and R = 0.706 m. Velocity v = Q/A = 0.682 m/s. Top width T = 6.71 m, so Fr = v/sqrt(g A/T) = 0.25, which is less than 1: the flow is subcritical. The velocity is below the permissible 1.0 m/s, so the section is safe against erosion.', null, '[{"point": "Manning: Q = (1/n) A R^(2/3) S^(1/2) solved by trial for depth", "marks": 2}, {"point": "(i) y = 1.178 m (A = 5.130 m2, P = 7.267 m, R = 0.706 m)", "marks": 3.5}, {"point": "(ii) v = Q/A = 0.682 m/s", "marks": 2}, {"point": "(iii) Fr = v/sqrt(g A/T) = 0.25 (subcritical); v <= 1.0 m/s so the channel is safe", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case12', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC12Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC12Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC12Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC12Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A lined power canal. Design the most economical (best hydraulic) trapezoidal section for a lined canal that carries 8.0 m3/s on a slope of 1 in 2000, with side slopes 1.0H : 1V and Manning n = 0.016. State the conditions used, find the depth and bottom width, and the velocity. (10 marks)', 'For the most economical trapezoid the hydraulic radius is R = y/2 and the sloping side equals half the top width, which gives b = 2 y (sqrt(1 + z^2) - z) = 2 y (sqrt(1 + 1.0^2) - 1.0) = 0.8284 y. Then A = (b + z y) y = 1.8284 y^2. Manning: Q = (1/n) A R^(2/3) S^(1/2) = (1/0.016) x 1.8284 y^2 x (y/2)^(2/3) x 0.02236 = 8.0. Solving gives y = 1.824 m, b = 1.511 m, A = 6.086 m2 and v = Q/A = 1.315 m/s. Such a section carries the largest discharge for a given area and slope, so it needs the least excavation and lining, although very deep sections are not always practical.', null, '[{"point": "Conditions: half the top width = sloping side; R = y/2", "marks": 2.5}, {"point": "b = 2 y (sqrt(1 + z^2) - z) = 0.8284 y", "marks": 2}, {"point": "A = 1.8284 y^2; Q = (1/n) A (y/2)^(2/3) S^(1/2) gives y = 1.824 m", "marks": 3.5}, {"point": "b = 1.511 m; v = 1.315 m/s", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case13', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC13Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC13Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC13Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC13Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A weir across a hill stream. The discharge over a broad-crested weir is Q = 1.705 Cd L H^1.5 (SI units, H = head over the crest). A weir of crest length 12.0 m with Cd = 0.85 works under a head of 0.45 m. Find (i) the discharge, (ii) the discharge if the head rises by 20%, and (iii) the percentage change in discharge and a short comment on what this shows for flood flows. (10 marks)', '(i) Q = 1.705 Cd L H^1.5 = 1.705 x 0.85 x 12.0 x 0.45^1.5 = 5.25 m3/s. (ii) With the head raised by 20% to 0.540 m, Q = 1.705 x 0.85 x 12.0 x 0.540^1.5 = 6.90 m3/s. (iii) Because Q is proportional to H^1.5, a 20% rise in head gives 1.315 times the discharge, an increase of 31.5%. Hence the water level upstream of a weir is sensitive to flood discharge, and the afflux upstream (flooding of fields and banks) must be checked for the design flood.', null, '[{"point": "(i) Q = 1.705 x 0.85 x 12.0 x 0.45^1.5 = 5.25 m3/s", "marks": 3.5}, {"point": "(ii) new head 0.540 m; Q = 6.90 m3/s", "marks": 3}, {"point": "(iii) change = 31.5% (Q varies as H^1.5, 1.2^1.5 = 1.315)", "marks": 2}, {"point": "Comment: a small rise in head gives a larger rise in discharge; the afflux must be limited upstream", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case14', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC14Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC14Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC14Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC14Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A research station measures the flow of a hill stream. A 90 degree V-notch is used to measure the flow of a small stream. For a V-notch Q = (8/15) Cd sqrt(2g) tan(theta/2) H^2.5. Find (i) the discharge when Cd = 0.6 and H = 0.18 m, (ii) the discharge if the head becomes 1.5 times larger, and (iii) the error in discharge caused by a head-reading error of 2 mm at H = 0.18 m. (10 marks)', '(i) Q = (8/15) x 0.6 x sqrt(2 x 9.81) x tan(45 deg) x 0.18^2.5 = 0.01948 m3/s = 19.5 L/s. (ii) Q is proportional to H^2.5, so with 1.5 H the discharge is 0.01948 x 1.5^2.5 = 0.05369 m3/s = 53.7 L/s. (iii) From Q = k H^2.5, dQ/Q = 2.5 dH/H = 2.5 x 0.002/0.18 = 0.0278, i.e. 2.78% or about 0.54 L/s. A V-notch is accurate for small flows because the head is large, but it is very sensitive to the head reading, so the gauge must be read carefully.', null, '[{"point": "(i) Q = 19.5 L/s", "marks": 4}, {"point": "(ii) Q = Q x 1.5^2.5 = 53.7 L/s", "marks": 2.5}, {"point": "(iii) dQ/Q = 2.5 dH/H = 2.78% (about 0.54 L/s)", "marks": 3.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case15', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC15Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC15Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC15Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC15Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A school water-storage tank is to be washed out. Water drains from a tank with a plan area of 6.00 m2 through a sharp-edged circular orifice 75 mm in diameter (Cd = 0.62) at the bottom of the tank. The water depth falls from 2.4 m to 0.3 m. Derive the time of emptying formula and use it to find (i) the initial discharge, and (ii) the time taken for the fall. (10 marks)', 'Let the depth be h at time t. In a small time dt the volume leaving is Cd a sqrt(2 g h) dt and the level falls by dh, so -A dh = Cd a sqrt(2 g h) dt. Integrating from H1 to H2: t = 2A (sqrt(H1) - sqrt(H2))/(Cd a sqrt(2g)). Orifice area a = pi x 0.075^2/4 = 0.004418 m2, A = 6.000 m2. (i) Initial discharge Q1 = 0.62 x 0.004418 x sqrt(2 x 9.81 x 2.4) = 0.01880 m3/s = 18.80 L/s. (ii) t = 2 x 6.000 x (sqrt(2.4) - sqrt(0.3))/(0.62 x 0.004418 x 4.429) = 991 s = 16.5 minutes.', null, '[{"point": "Derivation: -A dh = Cd a sqrt(2 g h) dt; integrate to t = 2A (sqrt(H1) - sqrt(H2))/(Cd a sqrt(2g))", "marks": 4}, {"point": "(i) Q1 = Cd a sqrt(2 g H1) = 18.80 L/s", "marks": 2.5}, {"point": "(ii) t = 991 s = 16.5 min", "marks": 3.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case16', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC16Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC16Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC16Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC16Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A circular sedimentation basin is drained for cleaning. Water drains from a circular tank 3.0 m in diameter through a sharp-edged circular orifice 100 mm in diameter (Cd = 0.6) at the bottom of the tank. The water depth falls from 1.8 m to 0.2 m. Derive the time of emptying formula and use it to find (i) the initial discharge, and (ii) the time taken for the fall. (10 marks)', 'Let the depth be h at time t. In a small time dt the volume leaving is Cd a sqrt(2 g h) dt and the level falls by dh, so -A dh = Cd a sqrt(2 g h) dt. Integrating from H1 to H2: t = 2A (sqrt(H1) - sqrt(H2))/(Cd a sqrt(2g)). Orifice area a = pi x 0.1^2/4 = 0.007854 m2, A = 7.069 m2. (i) Initial discharge Q1 = 0.6 x 0.007854 x sqrt(2 x 9.81 x 1.8) = 0.02800 m3/s = 28.00 L/s. (ii) t = 2 x 7.069 x (sqrt(1.8) - sqrt(0.2))/(0.6 x 0.007854 x 4.429) = 606 s = 10.1 minutes.', null, '[{"point": "Derivation: -A dh = Cd a sqrt(2 g h) dt; integrate to t = 2A (sqrt(H1) - sqrt(H2))/(Cd a sqrt(2g))", "marks": 4}, {"point": "(i) Q1 = Cd a sqrt(2 g H1) = 28.00 L/s", "marks": 2.5}, {"point": "(ii) t = 606 s = 10.1 min", "marks": 3.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case17', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC17Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC17Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC17Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC17Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A pumping station lifts water from a river sump in a hill town. A centrifugal pump delivers 25 L/s. The pump is 3.2 m above the sump water level, the delivery tank is 38 m above the pump, the friction losses are 0.6 m in the suction pipe and 4.5 m in the delivery pipe, and the pump efficiency is 70%. At this site the atmospheric pressure head is 7.6 m of water, the vapour pressure head is 0.25 m, and the manufacturer asks for NPSH required = 3.0 m. Find (i) the total head, (ii) the shaft power, and (iii) the NPSH available and whether the pump will run safely without cavitation. (10 marks)', '(i) Total head H = suction lift + delivery lift + losses = 3.2 + 38 + 0.6 + 4.5 = 46.30 m. (ii) P = w Q H/eta = 9.81 x 0.025 x 46.30/0.7 = 16.22 kW. (iii) NPSH available = atmospheric head - vapour head - static suction lift - suction friction = 7.6 - 0.25 - 3.2 - 0.6 = 3.55 m. The pump needs 3.0 m, so NPSHa exceeds NPSHr by 0.55 m: there is a margin and cavitation is not expected. Note how the lower atmospheric pressure at high altitude reduces NPSHa, which matters in the hills.', null, '[{"point": "(i) H = hs + Hd + hfs + hfd = 46.30 m", "marks": 2.5}, {"point": "(ii) P = w Q H/eta = 16.22 kW", "marks": 3}, {"point": "(iii) NPSHa = Ha - Hv - hs - hfs = 3.55 m", "marks": 2.5}, {"point": "NPSHa > NPSHr (3.0 m): safe, margin 0.55 m", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case18', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC18Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC18Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC18Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC18Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A booster pump is installed above a spring-collection chamber. A centrifugal pump delivers 12 L/s. The pump is 5.0 m above the sump water level, the delivery tank is 22 m above the pump, the friction losses are 0.9 m in the suction pipe and 3.1 m in the delivery pipe, and the pump efficiency is 62%. At this site the atmospheric pressure head is 7.6 m of water, the vapour pressure head is 0.25 m, and the manufacturer asks for NPSH required = 3.5 m. Find (i) the total head, (ii) the shaft power, and (iii) the NPSH available and whether the pump will run safely without cavitation. (10 marks)', '(i) Total head H = suction lift + delivery lift + losses = 5.0 + 22 + 0.9 + 3.1 = 31.00 m. (ii) P = w Q H/eta = 9.81 x 0.012 x 31.00/0.62 = 5.89 kW. (iii) NPSH available = atmospheric head - vapour head - static suction lift - suction friction = 7.6 - 0.25 - 5.0 - 0.9 = 1.45 m. The pump needs 3.5 m, so NPSHa is below NPSHr by 2.05 m: cavitation is likely; the pump should be lowered nearer the water level, the suction pipe enlarged or shortened, or a pump with a lower NPSHr chosen. Note how the lower atmospheric pressure at high altitude reduces NPSHa, which matters in the hills.', null, '[{"point": "(i) H = hs + Hd + hfs + hfd = 31.00 m", "marks": 2.5}, {"point": "(ii) P = w Q H/eta = 5.89 kW", "marks": 3}, {"point": "(iii) NPSHa = Ha - Hv - hs - hfs = 1.45 m", "marks": 2.5}, {"point": "NPSHa < NPSHr (3.5 m): cavitation likely; lower the pump or enlarge the suction pipe", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case19', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC19Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC19Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC19Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC19Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A growing town in southern Bhutan is planning its water supply. The census populations were 18200 in 1991, 23900 in 2001, 31200 in 2011, 40100 in 2021. Using the incremental increase method estimate the population in 2041. Then, taking a domestic demand of 135 Lpcd and Kuichling''s fire demand Q = 3182 sqrt(P) litres/min (P in thousands) for a fire lasting 4 hours, find the average domestic demand (m3/day) and the fire storage volume needed (m3). (10 marks)', 'Decadal increases: 5700, 7300, 8900; their mean x-bar = 7300.0. Incremental increases: 1600, 1600; mean y-bar = 1600.0. With n = 2 decades after 2021: P = 40100 + 2 x 7300.0 + (2 x 3/2) x 1600.0 = 59 500. Domestic demand = 59 500 x 135 L/day = 8 032 m3/day. Fire demand (Kuichling) = 3182 x sqrt(59.50) = 24 545 L/min; for 4 hours the volume is 24 545 x 240/1000 = 5 891 m3, which is kept as emergency storage in the service reservoir in addition to the equalising storage.', null, '[{"point": "Incremental increase method: Pn = P + n x (mean increase) + n(n+1)/2 x (mean incremental increase)", "marks": 2.5}, {"point": "increases 5700, 7300, 8900; mean 7300.0; mean incremental 1600.0; P2041 = 59 500", "marks": 3.5}, {"point": "domestic demand = 59 500 x 135/1000 = 8 032 m3/day", "marks": 1.5}, {"point": "fire demand = 24 545 L/min; 4 h storage = 5 891 m3", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case20', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC20Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC20Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC20Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC20Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A district headquarters town is planning an extension. The census populations were 6400 in 1990, 8900 in 2000, 11100 in 2010, 14100 in 2020. Using the incremental increase method estimate the population in 2040. Then, taking a domestic demand of 120 Lpcd and Kuichling''s fire demand Q = 3182 sqrt(P) litres/min (P in thousands) for a fire lasting 4 hours, find the average domestic demand (m3/day) and the fire storage volume needed (m3). (10 marks)', 'Decadal increases: 2500, 2200, 3000; their mean x-bar = 2566.7. Incremental increases: -300, 800; mean y-bar = 250.0. With n = 2 decades after 2020: P = 14100 + 2 x 2566.7 + (2 x 3/2) x 250.0 = 19 983. Domestic demand = 19 983 x 120 L/day = 2 398 m3/day. Fire demand (Kuichling) = 3182 x sqrt(19.98) = 14 224 L/min; for 4 hours the volume is 14 224 x 240/1000 = 3 414 m3, which is kept as emergency storage in the service reservoir in addition to the equalising storage.', null, '[{"point": "Incremental increase method: Pn = P + n x (mean increase) + n(n+1)/2 x (mean incremental increase)", "marks": 2.5}, {"point": "increases 2500, 2200, 3000; mean 2566.7; mean incremental 250.0; P2040 = 19 983", "marks": 3.5}, {"point": "domestic demand = 19 983 x 120/1000 = 2 398 m3/day", "marks": 1.5}, {"point": "fire demand = 14 224 L/min; 4 h storage = 3 414 m3", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case21', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC21Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC21Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC21Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC21Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A treatment plant for a growing town. Design a rectangular plain sedimentation tank for a flow of 3 600 m3/day with a surface overflow rate of 30 m3/m2/day, a depth of 3.0 m and a length to width ratio of 4:1. Find (i) the surface area, (ii) the length and width, (iii) the detention time, and (iv) the horizontal velocity of flow. (10 marks)', '(i) Surface area A = Q/vo = 3 600/30 = 120.0 m2. (ii) A = L x B with L = 4 B, so B = sqrt(120.0/4) = 5.48 m and L = 21.91 m; adopt 5.5 m x 22.0 m. (iii) Volume = 120.0 x 3.0 = 360.0 m3; detention time t = V/Q = 360.0/3 600 = 0.1000 day = 2.40 hours. (iv) Flow Q = 0.0417 m3/s; cross-section B x depth = 16.43 m2; horizontal velocity v = 0.00254 m/s = 0.25 cm/s, which is far below the scour velocity, so settled particles are not re-suspended. Allow extra depth for sludge storage and a freeboard.', null, '[{"point": "(i) A = Q/vo = 120.0 m2", "marks": 2}, {"point": "(ii) B = sqrt(A/4) = 5.48 m; L = 21.91 m (adopt 5.5 m x 22.0 m)", "marks": 3}, {"point": "(iii) detention time = volume/Q = 2.40 h", "marks": 2.5}, {"point": "(iv) v = Q/(B x depth) = 0.25 cm/s (check against scour)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case22', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC22Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC22Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC22Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC22Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A new treatment plant is planned for a hydropower colony. Design a rectangular plain sedimentation tank for a flow of 1 500 m3/day with a surface overflow rate of 24 m3/m2/day, a depth of 2.5 m and a length to width ratio of 3:1. Find (i) the surface area, (ii) the length and width, (iii) the detention time, and (iv) the horizontal velocity of flow. (10 marks)', '(i) Surface area A = Q/vo = 1 500/24 = 62.5 m2. (ii) A = L x B with L = 3 B, so B = sqrt(62.5/3) = 4.56 m and L = 13.69 m; adopt 4.6 m x 13.7 m. (iii) Volume = 62.5 x 2.5 = 156.2 m3; detention time t = V/Q = 156.2/1 500 = 0.1042 day = 2.50 hours. (iv) Flow Q = 0.0174 m3/s; cross-section B x depth = 11.41 m2; horizontal velocity v = 0.00152 m/s = 0.15 cm/s, which is far below the scour velocity, so settled particles are not re-suspended. Allow extra depth for sludge storage and a freeboard.', null, '[{"point": "(i) A = Q/vo = 62.5 m2", "marks": 2}, {"point": "(ii) B = sqrt(A/3) = 4.56 m; L = 13.69 m (adopt 4.6 m x 13.7 m)", "marks": 3}, {"point": "(iii) detention time = volume/Q = 2.50 h", "marks": 2.5}, {"point": "(iv) v = Q/(B x depth) = 0.15 cm/s (check against scour)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case23', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC23Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC23Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC23Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC23Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

For a new treatment works serving a growing district town, the engineer is sizing the filter house and has the following data. A treatment plant must filter 6 000 m3/day using rapid gravity sand filters designed at 5 m3/m2/hour. 3% of the filtered water is used for backwashing. Provide 4 filter units with a length to breadth ratio of 1.25. Find (i) the quantity of water to be filtered per day, (ii) the total and the individual filter area, and (iii) the size of each filter bed. State two reasons why the filter bed may be backwashed. (10 marks)', '(i) The plant must produce 6 000 m3/day for supply and a further 3% for backwash, so the water to be filtered is 6 180 m3/day. (ii) At 5 m3/m2/h the total area = 6 180/(5 x 24) = 51.50 m2; with 4 units each has 12.88 m2. (iii) With L = 1.25 B: B = sqrt(12.88/1.25) = 3.21 m and L = 4.01 m. A filter is backwashed when the head loss through the bed reaches the available limit, when the turbidity of the filtered water starts to rise (breakthrough), or after a fixed run time. One unit out of 4 is usually out of service for backwash, so the remaining units should be able to carry the load at an acceptable rate.', null, '[{"point": "(i) Qgross = 6 000 x (1 + 0.03) = 6 180 m3/day", "marks": 2}, {"point": "(ii) total area = Qgross/(rate x 24) = 51.50 m2; each = 12.88 m2", "marks": 3}, {"point": "(iii) B = sqrt(12.88/1.25) = 3.21 m; L = 4.01 m", "marks": 3}, {"point": "Backwash reasons: head loss reaches the limit (clogging), filtrate turbidity breaks through, or a fixed time (24-72 h) has passed", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case24', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC24Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC24Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC24Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC24Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

An older plant at a hill town is extended with a second filter block; the design data are as follows. A treatment plant must filter 2 400 m3/day using rapid gravity sand filters designed at 4.8 m3/m2/hour. 4% of the filtered water is used for backwashing. Provide 4 filter units with a length to breadth ratio of 1.5. Find (i) the quantity of water to be filtered per day, (ii) the total and the individual filter area, and (iii) the size of each filter bed. State two reasons why the filter bed may be backwashed. (10 marks)', '(i) The plant must produce 2 400 m3/day for supply and a further 4% for backwash, so the water to be filtered is 2 496 m3/day. (ii) At 4.8 m3/m2/h the total area = 2 496/(4.8 x 24) = 21.67 m2; with 4 units each has 5.42 m2. (iii) With L = 1.5 B: B = sqrt(5.42/1.5) = 1.90 m and L = 2.85 m. A filter is backwashed when the head loss through the bed reaches the available limit, when the turbidity of the filtered water starts to rise (breakthrough), or after a fixed run time. One unit out of 4 is usually out of service for backwash, so the remaining units should be able to carry the load at an acceptable rate.', null, '[{"point": "(i) Qgross = 2 400 x (1 + 0.04) = 2 496 m3/day", "marks": 2}, {"point": "(ii) total area = Qgross/(rate x 24) = 21.67 m2; each = 5.42 m2", "marks": 3}, {"point": "(iii) B = sqrt(5.42/1.5) = 1.90 m; L = 2.85 m", "marks": 3}, {"point": "Backwash reasons: head loss reaches the limit (clogging), filtrate turbidity breaks through, or a fixed time (24-72 h) has passed", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case25', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC25Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC25Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC25Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC25Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A new town supply is being commissioned. A supply of 2 400 m3/day is to be disinfected with bleaching powder containing 33% available chlorine. The chlorine dose is 2.5 mg/L. Find (i) the weight of chlorine needed per day, (ii) the weight of bleaching powder needed per day and per month (30 days), and (iii) state the contact time and free residual that the WHO guidelines recommend for effective disinfection at pH below 8. (10 marks)', '(i) 1 m3 = 1000 L, so chlorine = 2 400 m3/day x 2.5 g/m3 = 6 000 g = 6.00 kg/day. (ii) Bleaching powder holds only 33% chlorine, so the powder needed is 6.00/0.33 = 18.18 kg/day, i.e. about 545 kg for 30 days. (iii) For effective disinfection by chlorine WHO advises a free chlorine residual of at least 0.5 mg/L after a contact time of at least 30 minutes at a pH below 8.0, and low turbidity (ideally median below 1 NTU, and not above 5 NTU) because particles shield microbes. The dose in (i) is therefore the sum of the chlorine demand of the water plus this residual.', null, '[{"point": "(i) chlorine = Q x dose = 2 400 x 2.5/1000 = 6.00 kg/day", "marks": 3}, {"point": "(ii) bleaching powder = 6.00/0.33 = 18.18 kg/day = 545 kg/month", "marks": 3.5}, {"point": "(iii) at least 0.5 mg/L free chlorine residual after at least 30 minutes of contact at pH below 8 (and turbidity ideally below 1 NTU)", "marks": 3.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: WHO, Guidelines for drinking-water quality, 4th edition incorporating the 1st addendum https://www.who.int/publications/i/item/9789241549950 ; WHO treatment methods annex https://www.who.int/docs/default-source/wash-documents/wash-chemicals/treatment-methods-and-performance.pdf"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case26', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC26Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC26Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC26Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC26Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A small town pumps from a river source to a hill-top reservoir. The hourly demand of a town as a percentage of the daily demand is: 00-06 h: 0.98, 0.79, 0.79, 0.79, 1.18, 2.36; 06-12 h: 5.11, 7.07, 6.68, 5.70, 5.11, 4.72; 12-18 h: 4.72, 4.52, 4.32, 4.52, 5.30, 7.07; 18-24 h: 7.27, 6.88, 5.70, 3.93, 2.75, 1.77. The pump delivers at a uniform rate only from 06:00 to 22:00 h each day. By the mass-curve (cumulative difference) method find the storage capacity of the service reservoir as a percentage of the daily demand and its volume for a daily demand of 2400 m3. (10 marks)', 'The pump delivers 100% of the day''s demand in 16 hours, i.e. 6.25% per hour between 06:00 and 22:00 h. The cumulative of (supply - demand) in percent at the end of each hour from 01:00 to 24:00 is: -1.0, -1.8, -2.6, -3.3, -4.5, -6.9, -5.7, -6.6, -7.0, -6.4, -5.3, -3.8, -2.2, -0.5, 1.4, 3.2, 4.1, 3.3, 2.3, 1.6, 2.2, 4.5, 1.8, -0.0. The highest value is +4.52% (reservoir fullest) and the lowest is -6.99% (reservoir at its minimum). The storage needed is the range, 4.52 - (-6.99) = 11.51% of the daily demand. For 2400 m3/day this is 276 m3. Fire reserve and emergency storage are added to this equalising (balancing) storage.', null, '[{"point": "Pumping rate = 100/16 = 6.25% of daily demand per hour for 16 h", "marks": 2}, {"point": "Cumulative (supply - demand) worked hour by hour; the maximum surplus and the maximum deficit found", "marks": 3}, {"point": "Maximum surplus 4.52%, maximum deficit -6.99%; storage = 11.51% of daily demand", "marks": 3}, {"point": "Volume = 276 m3 (add fire and emergency storage separately)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case27', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC27Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC27Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC27Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC27Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A pumping station is run in the cheaper-power daytime period. The hourly demand of a town as a percentage of the daily demand is: 00-06 h: 0.98, 0.79, 0.79, 0.79, 1.18, 2.36; 06-12 h: 5.11, 7.07, 6.68, 5.70, 5.11, 4.72; 12-18 h: 4.72, 4.52, 4.32, 4.52, 5.30, 7.07; 18-24 h: 7.27, 6.88, 5.70, 3.93, 2.75, 1.77. The pump delivers at a uniform rate only from 05:00 to 13:00 h each day. By the mass-curve (cumulative difference) method find the storage capacity of the service reservoir as a percentage of the daily demand and its volume for a daily demand of 2400 m3. (10 marks)', 'The pump delivers 100% of the day''s demand in 8 hours, i.e. 12.50% per hour between 05:00 and 13:00 h. The cumulative of (supply - demand) in percent at the end of each hour from 01:00 to 24:00 is: -1.0, -1.8, -2.6, -3.3, -4.5, 5.6, 13.0, 18.4, 24.3, 31.1, 38.5, 46.2, 54.0, 49.5, 45.2, 40.7, 35.4, 28.3, 21.0, 14.1, 8.4, 4.5, 1.8, 0.0. The highest value is +54.03% (reservoir fullest) and the lowest is -4.52% (reservoir at its minimum). The storage needed is the range, 54.03 - (-4.52) = 58.55% of the daily demand. For 2400 m3/day this is 1405 m3. Fire reserve and emergency storage are added to this equalising (balancing) storage.', null, '[{"point": "Pumping rate = 100/8 = 12.50% of daily demand per hour for 8 h", "marks": 2}, {"point": "Cumulative (supply - demand) worked hour by hour; the maximum surplus and the maximum deficit found", "marks": 3}, {"point": "Maximum surplus 54.03%, maximum deficit -4.52%; storage = 58.55% of daily demand", "marks": 3}, {"point": "Volume = 1405 m3 (add fire and emergency storage separately)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case28', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC28Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC28Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC28Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC28Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A hill catchment above a proposed intake. The ordinates of a 1-hour unit hydrograph of a small catchment at hourly intervals from t = 1 h are (m3/s per cm): 2, 8, 14, 10, 6, 3, 1. A storm produces effective rainfall of 1.5 cm, 2.5 cm, 1.0 cm in three successive hours. Taking a constant baseflow of 3.0 m3/s, compute the ordinates of the resulting flood hydrograph and find the peak discharge and the time to peak. (10 marks)', 'The direct runoff at any hour is the sum of the contributions of the three rainfall blocks, each equal to the effective rain times the unit-hydrograph ordinate (by superposition and proportionality). Block 1.5 cm + 2.5 cm + 1.0 cm starting at hours 0, 1 and 2. Result (direct runoff, m3/s, at t = 1, 2, ... h): 3.0, 17.0, 43.0, 58.0, 48.0, 29.5, 15.0, 5.5, 1.0. Adding the baseflow of 3.0 m3/s gives the flood hydrograph: 6.0, 20.0, 46.0, 61.0, 51.0, 32.5, 18.0, 8.5, 4.0. The peak discharge is 61.0 m3/s at t = 4 hours after the start of the rain. The total direct runoff volume equals the effective rainfall depth over the catchment area, which can be used to check the sum.', null, '[{"point": "Method: direct runoff = sum of each hour''s effective rain x the unit hydrograph lagged by one hour (convolution)", "marks": 2.5}, {"point": "Direct runoff ordinates (m3/s): 3.0, 17.0, 43.0, 58.0, 48.0, 29.5, 15.0, 5.5, 1.0", "marks": 3.5}, {"point": "Add baseflow: 6.0, 20.0, 46.0, 61.0, 51.0, 32.5, 18.0, 8.5, 4.0", "marks": 2}, {"point": "Peak = 61.0 m3/s at t = 4 h", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case29', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC29Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC29Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC29Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC29Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A rice-growing valley irrigation scheme. A paddy field command of 120 ha has a seasonal crop evapotranspiration of 620 mm and effective rainfall of 240 mm during the season. Field application efficiency is 60% and conveyance efficiency of the canals is 75%. Find (i) the net irrigation requirement, (ii) the gross requirement at the canal head in mm, (iii) the volume of water needed for the whole area in m3, and (iv) the continuous discharge needed at the head if the water is supplied over 110 days. (10 marks)', '(i) The net irrigation requirement is the crop water need not met by rain: 620 - 240 = 380 mm. (ii) Allowing for application losses at the field, FIR = 380/0.6 = 633.3 mm; allowing for canal conveyance losses, GIR = 633.3/0.75 = 844.4 mm at the head of the canal. (iii) Volume = 844.4 mm x 120 ha = 0.8444 m x 1 200 000 m2 = 1 013 333 m3. (iv) Over 110 days the continuous discharge is 1 013 333/(110 x 86 400) = 0.107 m3/s, i.e. 107 L/s. The corresponding duty is 1125 ha per m3/s.', null, '[{"point": "(i) NIR = ETc - effective rain = 380 mm", "marks": 2}, {"point": "(ii) field requirement = 633.3 mm; gross = 844.4 mm", "marks": 3}, {"point": "(iii) volume = 844.4/1000 x 120 x 10 000 = 1 013 333 m3", "marks": 2.5}, {"point": "(iv) Q = volume/(period x 86 400) = 0.107 m3/s", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case30', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC30Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC30Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC30Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC30Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A canal in the alluvial plain at the foot hills. Design an alluvial (regime) canal carrying 15 m3/s by Lacey''s theory with a silt factor f = 1.0. Lacey''s equations: V = (Q f^2/140)^(1/6); R = 5 V^2/(2 f); P = 4.75 sqrt(Q); S = f^(5/3)/(3340 Q^(1/6)). Find the velocity, hydraulic mean radius, area, wetted perimeter and bed slope. (10 marks)', 'V = (Q f^2/140)^(1/6) = (15 x 1.0^2/140)^(1/6) = 0.689 m/s. R = 5 V^2/(2 f) = 5 x 0.689^2/(2 x 1.0) = 1.187 m. Area A = Q/V = 15/0.689 = 21.77 m2. Wetted perimeter P = 4.75 sqrt(15) = 18.40 m. Bed slope S = f^(5/3)/(3340 Q^(1/6)) = 1.0^(5/3)/(3340 x 15^(1/6)) = 0.000191, i.e. about 1 in 5245. Check: A/P = 1.183 m, close to R. Lacey''s theory applies to canals in loose alluvium in regime; hill-slope canals with coarse beds need different treatment.', null, '[{"point": "V = (Q f^2/140)^(1/6) = 0.689 m/s", "marks": 2.5}, {"point": "R = 5V2/(2f) = 1.187 m; A = Q/V = 21.77 m2", "marks": 3}, {"point": "P = 4.75 sqrt(Q) = 18.40 m", "marks": 2}, {"point": "S = 0.000191 = 1 in 5245", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case31', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC31Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC31Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC31Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC31Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A soil laboratory tests a sample of river-bed sand. In a constant-head permeability test a soil sample 10 cm in diameter and 15 cm long carried 420 cm3 of water in 60 s under a constant head difference of 30 cm. Find (i) the coefficient of permeability by Darcy''s law, (ii) the Darcy velocity, and (iii) the seepage per day through a flow area of 30 m2 of the same soil under a hydraulic gradient of 0.04. (10 marks)', 'Darcy''s law: Q = k i A with i = h/L. Sample area A = pi x 0.1^2/4 = 0.00785 m2; Q = 0.00042/60 = 7.000e-06 m3/s. (i) k = Q L/(A h) = 7.000e-06 x 0.15/(0.00785 x 0.3) = 4.46e-04 m/s (4.46e-02 cm/s). (ii) Test gradient i = 0.3/0.15 = 2.00; Darcy velocity v = k i = 8.91e-04 m/s. (iii) For i = 0.04 and A = 30 m2: q = k i A = 4.46e-04 x 0.04 x 30 = 5.348e-04 m3/s = 46.20 m3/day. The real velocity in the pores is higher: v/n, where n is the porosity.', null, '[{"point": "(i) k = Q L/(A h) = 4.46e-04 m/s", "marks": 4}, {"point": "(ii) v = k i (test gradient i = h/L = 2.00) = 8.91e-04 m/s", "marks": 2.5}, {"point": "(iii) q = k i A = 46.20 m3/day", "marks": 3.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case32', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC32Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC32Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC32Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC32Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A laboratory of a small town sewage plant. The 5-day BOD at 20 C of a wastewater sample is 210 mg/L and the reaction rate constant is k = 0.23 per day (base e). Find (i) the ultimate BOD, (ii) the BOD after 3 days at 20 C, and (iii) the 5-day BOD if the test were run at 28 C using kT = k20 x 1.047^(T - 20). (10 marks)', 'The BOD exerted in t days is Lt = Lu (1 - e^(-kt)). (i) Lu = BOD5/(1 - e^(-5k)) = 210/(1 - e^(-1.15)) = 210/0.6834 = 307.3 mg/L. (ii) BOD3 = 307.3 x (1 - e^(-0.69)) = 153.2 mg/L. (iii) At 28 C: kT = 0.23 x 1.047^(28-20) = 0.332 per day, so BOD5 = 307.3 x (1 - e^(-1.661)) = 248.9 mg/L. Note that a warmer temperature makes the reaction faster, so more of the ultimate BOD is exerted in the same 5 days, although the ultimate BOD itself is unchanged.', null, '[{"point": "BOD curve: Lt = Lu (1 - e^(-kt))", "marks": 2}, {"point": "(i) Lu = 210/(1 - e^(-5 x 0.23)) = 307.3 mg/L", "marks": 3}, {"point": "(ii) L3 = 153.2 mg/L", "marks": 2}, {"point": "(iii) kT = 0.332/day; BOD5 at 28 C = 248.9 mg/L", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case33', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC33Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC33Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC33Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC33Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A new sewer line for a hostel and residential colony. A sewer serves 4 800 people. Water supply is 135 Lpcd, 80% of it reaches the sewer, and the peak flow is 3.0 times the average. The sewer is laid at a slope of 1 in 250 (Manning n = 0.013). Standard pipe diameters available (mm): 150, 200, 250, 300, 375, 450. Find (i) the peak sewage flow, (ii) the smallest standard diameter that can carry it flowing just full, and (iii) the depth of flow and velocity at the peak flow in that pipe. (10 marks)', '(i) Average sewage flow = 4 800 x 135 x 0.8 = 518 400 L/day; peak = 3.0 x average, so Qpeak = 0.01800 m3/s = 18.0 L/s. (ii) For a full circular pipe A = pi D^2/4 and R = D/4, so Qfull = (1/n) A R^(2/3) S^(1/2). 150 mm: 9.6 L/s; 200 mm: 20.7 L/s; 250 mm: 37.6 L/s; 300 mm: 61.2 L/s; 375 mm: 110.9 L/s; 450 mm: 180.3 L/s. The smallest adequate size is 200 mm (Qfull = 20.7 L/s, Vfull = 0.66 m/s). (iii) q/Qfull = 0.868. Solving the partial-flow equations for the central angle (4.052 rad) gives a depth of flow d = 144 mm, d/D = 0.72, flow area 0.0242 m2 and velocity v = Q/A = 0.74 m/s. The velocity should not fall below the self-cleansing value (commonly taken as about 0.6 m/s or more) nor exceed the limit for scour of the pipe material.', null, '[{"point": "(i) Qpeak = 4 800 x 135 x 0.8 x 3.0/86 400 000 = 18.0 L/s", "marks": 2.5}, {"point": "(ii) full-flow capacity by Manning: D = 200 mm gives 20.7 L/s (smaller sizes are insufficient)", "marks": 3}, {"point": "(iii) q/Q = 0.868; depth = 144 mm (d/D = 0.72); v = 0.74 m/s", "marks": 4.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case34', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC34Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC34Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC34Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC34Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A proposed mini-hydro scheme on a perennial stream. A run-of-river power plant has a design flow of 1.8 m3/s and a net head of 62 m. The turbine efficiency is 88% and the generator efficiency is 95%. Find (i) the installed capacity in kW and MW, (ii) the annual energy if the plant factor is 55%, and (iii) the annual income if energy is sold at Nu 2.5 per kWh. Give two reasons why a plant factor is less than 100% for a run-of-river scheme. (10 marks)', '(i) Power P = w Q H x eta (overall) = 9.81 x 1.8 x 62 x (0.88 x 0.95) = 915 kW, i.e. 0.92 MW. (ii) Energy per year = installed capacity x hours in a year x plant factor = 915 x 8760 x 0.55 = 4 409 672 kWh = 4.41 GWh. (iii) Income = 4 409 672 x 2.5 = Nu 11 024 180, about Nu 11.0 million per year (the tariff is taken as given). A run-of-river plant has a plant factor below 100% because river flow varies with the season and is much lower in the dry winter months, because turbines must be shut down for maintenance and repairs, and because some water must be left in the river as environmental flow.', null, '[{"point": "(i) P = w Q H eta = 9.81 x 1.8 x 62 x 0.836 = 915 kW = 0.92 MW", "marks": 3.5}, {"point": "(ii) E = P x 8760 x PF = 4.41 GWh/year", "marks": 3}, {"point": "(iii) income = 11.0 million Nu/year", "marks": 1.5}, {"point": "Reasons: seasonal river flow (low in winter); maintenance and outages; fluctuating demand; releases for environmental flow", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case35', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC35Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC35Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC35Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC35Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A micro-hydro scheme for a village cluster. A run-of-river power plant has a design flow of 0.35 m3/s and a net head of 28 m. The turbine efficiency is 80% and the generator efficiency is 90%. Find (i) the installed capacity in kW and MW, (ii) the annual energy if the plant factor is 45%, and (iii) the annual income if energy is sold at Nu 3.0 per kWh. Give two reasons why a plant factor is less than 100% for a run-of-river scheme. (10 marks)', '(i) Power P = w Q H x eta (overall) = 9.81 x 0.35 x 28 x (0.8 x 0.9) = 69 kW, i.e. 0.07 MW. (ii) Energy per year = installed capacity x hours in a year x plant factor = 69 x 8760 x 0.45 = 272 863 kWh = 0.27 GWh. (iii) Income = 272 863 x 3.0 = Nu 818 588, about Nu 0.8 million per year (the tariff is taken as given). A run-of-river plant has a plant factor below 100% because river flow varies with the season and is much lower in the dry winter months, because turbines must be shut down for maintenance and repairs, and because some water must be left in the river as environmental flow.', null, '[{"point": "(i) P = w Q H eta = 9.81 x 0.35 x 28 x 0.720 = 69 kW = 0.07 MW", "marks": 3.5}, {"point": "(ii) E = P x 8760 x PF = 0.27 GWh/year", "marks": 3}, {"point": "(iii) income = 0.8 million Nu/year", "marks": 1.5}, {"point": "Reasons: seasonal river flow (low in winter); maintenance and outages; fluctuating demand; releases for environmental flow", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case36', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC36Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC36Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC36Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC36Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A small gravity dam for a hill-stream reservoir. A concrete gravity dam has a vertical upstream face, a height of 20 m (reservoir full to the top, no tail water), a crest width of 4 m and a base width of 15 m. Unit weight of concrete = 23.5 kN/m3 and of water = 9.81 kN/m3. Ignore uplift. For one metre length of the dam find (i) the total water thrust and its moment about the toe, (ii) the resisting moment and factor of safety against overturning, (iii) the factor of safety against sliding if the friction coefficient is 0.6, and (iv) the maximum and minimum stresses at the base. (10 marks)', 'Take 1 m length. Water thrust P = 0.5 x 9.81 x 20^2 = 1962 kN acting 6.67 m above the base (upstream face vertical), giving an overturning moment of 13080 kN m about the toe. Weights: rectangular part W1 = 23.5 x 4 x 20 = 1880 kN at 13.00 m from the toe; triangular part W2 = 23.5 x 0.5 x 11.0 x 20 = 2585 kN at 7.33 m from the toe. Total W = 4465 kN and the resisting moment is 43397 kN m. (ii) FOS against overturning = resisting/overturning = 43397/13080 = 3.32. (iii) Sliding FOS = mu (W - U)/P = 0.6 x 4465/1962 = 1.37. (iv) The resultant cuts the base at x = (MR - MO - MU)/(W - U) = 6.79 m from the toe, eccentricity e = B/2 - x = 0.71 m (within the middle third if e <= B/6 = 2.50 m). Stresses = (V/B)(1 +- 6e/B): maximum 382 kPa, minimum 213 kPa, both compressive. Conclusion: sliding FOS 1.37 is above 1 but a larger margin (usually 1.5 or more with shear-friction) is wanted, and the overturning FOS is 3.32.', null, '[{"point": "(i) P = 0.5 w H2 = 1962 kN; moment about toe = P H/3 = 13080 kN m", "marks": 2}, {"point": "(ii) W = 4465 kN; resisting moment about toe = 43397 kN m; FOS(overturning) = 3.32", "marks": 3}, {"point": "(iii) FOS(sliding) = 0.6 (W - U)/P = 1.37", "marks": 2}, {"point": "(iv) e = 0.71 m; max = 382 kPa; min = 213 kPa", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case37', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC37Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC37Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC37Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC37Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A taller gravity dam on a rock foundation is checked with uplift. A concrete gravity dam has a vertical upstream face, a height of 24 m (reservoir full to the top, no tail water), a crest width of 5 m and a base width of 18 m. Unit weight of concrete = 23.5 kN/m3 and of water = 9.81 kN/m3. Uplift acts on the base with full pressure head at the heel varying uniformly to zero at the toe. For one metre length of the dam find (i) the total water thrust and its moment about the toe, (ii) the resisting moment and factor of safety against overturning, (iii) the factor of safety against sliding if the friction coefficient is 0.6, and (iv) the maximum and minimum stresses at the base. (10 marks)', 'Take 1 m length. Water thrust P = 0.5 x 9.81 x 24^2 = 2825 kN acting 8.00 m above the base (upstream face vertical), giving an overturning moment of 22602 kN m about the toe. Uplift U = 0.5 x 9.81 x 24 x 18 = 2119 kN acting at 2B/3 = 12.00 m from the toe; its overturning moment about the toe is 25428 kN m. Weights: rectangular part W1 = 23.5 x 5 x 24 = 2820 kN at 15.50 m from the toe; triangular part W2 = 23.5 x 0.5 x 13.0 x 24 = 3666 kN at 8.67 m from the toe. Total W = 6486 kN and the resisting moment is 75482 kN m. (ii) FOS against overturning = resisting/overturning = 75482/48030 = 1.57. (iii) Sliding FOS = mu (W - U)/P = 0.6 x 4367/2825 = 0.93. (iv) The resultant cuts the base at x = (MR - MO - MU)/(W - U) = 6.29 m from the toe, eccentricity e = B/2 - x = 2.71 m (within the middle third if e <= B/6 = 3.00 m). Stresses = (V/B)(1 +- 6e/B): maximum 462 kPa, minimum 23 kPa, both compressive. Conclusion: sliding FOS 0.93 is below 1, so the section is unsafe against sliding as drawn; a shear key, a wider base, drainage to cut uplift, or a rough foundation is needed, and the overturning FOS is 1.57.', null, '[{"point": "(i) P = 0.5 w H2 = 2825 kN; moment about toe = P H/3 = 22602 kN m", "marks": 2}, {"point": "(ii) W = 6486 kN; resisting moment about toe = 75482 kN m; FOS(overturning) = 1.57", "marks": 3}, {"point": "(iii) FOS(sliding) = 0.6 (W - U)/P = 0.93", "marks": 2}, {"point": "(iv) e = 2.71 m; max = 462 kPa; min = 23 kPa", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case38', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC38Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC38Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC38Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC38Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A distribution pipeline in a hill village. A 100 mm diameter pipeline 850 m long is laid in a trench 0.6 m wide and 1.2 m deep on a 100 mm thick sand bed. Rates (assumed): excavation Nu 180 per m3, sand bedding supplied and laid Nu 1450 per m3, pipe supplied, laid and jointed Nu 620 per metre. Prepare the quantities and the estimate for (i) excavation, (ii) bedding, and (iii) backfilling with the excavated soil, and give the total cost of excavation, bedding and pipe. (10 marks)', '(i) Excavation = length x width x depth = 850 x 0.6 x 1.2 = 612.0 m3. (ii) Sand bedding = 850 x 0.6 x 0.1 = 51.0 m3. (iii) The pipe occupies pi x 0.1^2/4 x 850 = 6.68 m3; backfill with excavated soil = excavation - bedding - pipe = 612.0 - 51.0 - 6.68 = 554.3 m3 (the surplus after allowing for swell is disposed of). Cost: excavation 612.0 x 180 = Nu 110 160; bedding 51.0 x 1450 = Nu 73 950; pipe 850 x 620 = Nu 527 000; total Nu 711 110. The rates are assumed for practice; in real estimates the current Schedule of Rates is used and the quantities are entered in a measurement sheet.', null, '[{"point": "(i) excavation = L x w x d = 612.0 m3", "marks": 2.5}, {"point": "(ii) bedding = 850 x 0.6 x 0.1 = 51.0 m3", "marks": 2}, {"point": "(iii) pipe volume = 6.68 m3; backfill = 612.0 - 51.0 - 6.68 = 554.3 m3", "marks": 2.5}, {"point": "Cost: excavation 110 160 + bedding 73 950 + pipe 527 000 = Nu 711 110", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case39', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC39Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC39Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC39Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC39Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A small hill catchment above a village drain. A catchment has a longest flow path of 2800 m with a fall of 340 m. It has 60 ha of forest (C = 0.3), 25 ha of terraced farmland (C = 0.45), 15 ha of village and roads (C = 0.8). Kirpich''s formula is tc = 0.0195 L^0.77 S^-0.385 (tc in minutes, L in metres, S in m/m). The local design intensity-duration relation is i = 1800/(t + 15)^0.9 (i in mm/h, t in minutes). Find (i) the time of concentration, (ii) the design intensity, (iii) the weighted runoff coefficient, and (iv) the peak discharge by the rational method Q = C i A/360 (A in ha, Q in m3/s). (10 marks)', '(i) S = 340/2800 = 0.1214; tc = 0.0195 x 2800^0.77 x 0.1214^-0.385 = 19.8 minutes. (ii) The design storm duration is taken equal to tc: i = 1800/(19.8 + 15)^0.9 = 73.7 mm/h. (iii) The weighted C = sum(Ci Ai)/sum(Ai) = (60 x 0.3 + 25 x 0.45 + 15 x 0.8)/100 = 0.412. (iv) Q = C i A/360 = 0.412 x 73.7 x 100/360 = 8.45 m3/s. The rational method is suitable only for small catchments; steep hill catchments respond quickly, so the storm duration and the intensity should be checked against local rainfall records.', null, '[{"point": "(i) S = 0.1214; tc = 19.8 min", "marks": 2.5}, {"point": "(ii) i = 73.7 mm/h", "marks": 2}, {"point": "(iii) C = 0.412", "marks": 2.5}, {"point": "(iv) A = 100 ha; Q = 8.45 m3/s", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case40', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC40Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC40Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC40Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC40Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A river gauging station records annual floods. The annual maximum flood peaks (m3/s) of a river over 12 years are: 420, 515, 380, 640, 470, 560, 710, 450, 395, 600, 530, 480. Use the Gumbel frequency-factor form Q_T = mean + K s, with K = -(sqrt(6)/pi) [0.5772 + ln ln (T/(T - 1))] (sample-size correction ignored). Find (i) the mean and the standard deviation (n - 1 divisor), (ii) the 50-year and 100-year floods, and (iii) the probability that the 100-year flood is equalled or exceeded at least once in a design life of 50 years. (10 marks)', '(i) The mean of the 12 values is 512.5 m3/s and the sample standard deviation is 101.0 m3/s. (ii) Frequency factor K = -(sqrt(6)/pi)[0.5772 + ln ln(T/(T-1))]: for T = 50, K = 2.592 and Q = 512.5 + 2.592 x 101.0 = 774 m3/s; for T = 100, K = 3.137 and Q = 829 m3/s. (iii) The chance that the T-year flood occurs in any one year is 1/T; the risk of at least one occurrence in N years is 1 - (1 - 1/T)^N = 1 - (1 - 1/100)^50 = 39.5%. A 100-year design flood therefore still carries a considerable risk over the life of a structure, which is why the importance of the structure decides the return period.', null, '[{"point": "(i) mean = 512.5 m3/s; s = 101.0 m3/s", "marks": 3}, {"point": "(ii) K50 = 2.592, Q50 = 774 m3/s", "marks": 2.5}, {"point": "K100 = 3.137, Q100 = 829 m3/s", "marks": 2}, {"point": "(iii) risk = 1 - (1 - 1/100)^50 = 39.5%", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case41', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC41Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC41Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC41Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC41Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A mountain stream gauge near a proposed bridge. The annual maximum flood peaks (m3/s) of a river over 10 years are: 96, 128, 84, 150, 110, 135, 102, 175, 90, 122. Use the Gumbel frequency-factor form Q_T = mean + K s, with K = -(sqrt(6)/pi) [0.5772 + ln ln (T/(T - 1))] (sample-size correction ignored). Find (i) the mean and the standard deviation (n - 1 divisor), (ii) the 25-year and 50-year floods, and (iii) the probability that the 50-year flood is equalled or exceeded at least once in a design life of 25 years. (10 marks)', '(i) The mean of the 10 values is 119.2 m3/s and the sample standard deviation is 28.7 m3/s. (ii) Frequency factor K = -(sqrt(6)/pi)[0.5772 + ln ln(T/(T-1))]: for T = 25, K = 2.044 and Q = 119.2 + 2.044 x 28.7 = 178 m3/s; for T = 50, K = 2.592 and Q = 194 m3/s. (iii) The chance that the T-year flood occurs in any one year is 1/T; the risk of at least one occurrence in N years is 1 - (1 - 1/T)^N = 1 - (1 - 1/50)^25 = 39.7%. A 100-year design flood therefore still carries a considerable risk over the life of a structure, which is why the importance of the structure decides the return period.', null, '[{"point": "(i) mean = 119.2 m3/s; s = 28.7 m3/s", "marks": 3}, {"point": "(ii) K25 = 2.044, Q25 = 178 m3/s", "marks": 2.5}, {"point": "K50 = 2.592, Q50 = 194 m3/s", "marks": 2}, {"point": "(iii) risk = 1 - (1 - 1/50)^25 = 39.7%", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case42', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC42Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC42Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC42Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC42Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A diversion weir on a gravel and sand riverbed. A weir on a pervious foundation holds an unbalanced head of 3.5 m. The impervious floor path (horizontal plus vertical creep) is 4 m + 3 m + 20 m + 3 m + 14 m = 44 m in total. Using Bligh''s creep theory with coefficient C = 12, (i) check whether the creep length is safe against piping, (ii) find the hydraulic gradient, and (iii) find the floor thickness needed to resist uplift at the point 7 m along the path from the upstream end, taking the specific gravity of the floor material as 2.24 and the thickness t = 4h/(3(G - 1)), where h is the residual uplift head at that point. (10 marks)', 'Bligh''s theory assumes that the head is lost uniformly along the creep path. Required creep length L = C H = 12 x 3.5 = 42.0 m; the creep length provided is 44 m, so the floor is safe against piping. The hydraulic gradient is H/L = 3.5/44 = 0.080, i.e. 1 in 12.6. The head lost up to a point 7 m along the path is H x 7/44 = 0.56 m, so the residual uplift head there is 2.94 m. To resist this uplift the floor thickness is t = 4h/(3(G - 1)) = 4 x 2.94/(3 x 1.24) = 3.16 m. Khosla''s method, which accounts for the flow-net, is used for final design of important works.', null, '[{"point": "(i) Required creep length = C H = 12 x 3.5 = 42.0 m; provided 44 m: safe", "marks": 3}, {"point": "(ii) Hydraulic gradient = H/Lc = 1/12.6 = 0.080", "marks": 2}, {"point": "(iii) Uplift head at 7 m = H (1 - 7/44) = 2.94 m", "marks": 2.5}, {"point": "t = 4 x 2.94/(3 x 1.24) = 3.16 m", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case43', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC43Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC43Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC43Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC43Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A river-water treatment study. A discrete spherical silt particle 0.05 mm in diameter and specific gravity 2.65 settles in water of kinematic viscosity 1.14 x 10^-6 m2/s. Using Stokes'' law v = g (SG - 1) d^2/(18 nu), find (i) the settling velocity and check that the Reynolds number justifies Stokes'' law (Re < 1), (ii) the time to settle through a depth of 3.0 m, and (iii) whether an ideal settling tank of surface area 90 m2 receiving 180 m3/h removes all such particles. (10 marks)', '(i) vs = g (SG - 1) d^2/(18 nu) = 9.81 x 1.65 x (0.00005)^2/(18 x 1.14e-06) = 0.00197 m/s = 1.972 mm/s. Reynolds number Re = vs d/nu = 0.086, which is less than 1, so the flow around the particle is laminar and Stokes'' law applies. (ii) Time to settle 3.0 m = 3.0/0.00197 = 1521 s = 25.4 minutes. (iii) In an ideal settling tank all particles with a settling velocity greater than or equal to the surface overflow rate vo = Q/A are removed. Here vo = 180/3600/90 = 0.000556 m/s = 0.556 mm/s. As vs = 1.972 mm/s is larger, these particles are completely removed.', null, '[{"point": "(i) vs = 1.972 mm/s; Re = 0.086 (< 1, valid)", "marks": 4}, {"point": "(ii) t = 3.0/vs = 25.4 min", "marks": 2.5}, {"point": "(iii) overflow rate = Q/A = 0.556 mm/s vs vs 1.972 mm/s: all removed", "marks": 3.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case44', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC44Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC44Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC44Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC44Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A tube-well water analysis. A groundwater sample contains calcium 96 mg/L and magnesium 30 mg/L (as the ions) and a total alkalinity of 190 mg/L as CaCO3. Taking the equivalent factors 2.497 for Ca and 4.118 for Mg to express them as CaCO3, find (i) the total hardness, (ii) the carbonate and non-carbonate hardness, and (iii) name two methods of removing the non-carbonate hardness. (10 marks)', '(i) Total hardness = 2.497 x 96 + 4.118 x 30 = 240 + 124 = 363 mg/L as CaCO3. (ii) Carbonate (temporary) hardness equals the alkalinity if the alkalinity is smaller than the total hardness: 190 mg/L; the non-carbonate (permanent) hardness is the remainder, 363 - 190 = 173 mg/L. (iii) Carbonate hardness is removed by boiling or by lime. Non-carbonate hardness needs the lime-soda process (soda ash precipitates the calcium), or ion-exchange softening with zeolite resin, or membrane processes such as reverse osmosis or nanofiltration.', null, '[{"point": "(i) TH = 2.497 x 96 + 4.118 x 30 = 363 mg/L as CaCO3", "marks": 3.5}, {"point": "(ii) carbonate hardness = lesser of TH and alkalinity = 190 mg/L; non-carbonate = 173 mg/L", "marks": 3.5}, {"point": "(iii) Lime-soda process (soda ash for non-carbonate hardness), ion exchange (zeolite) or reverse osmosis", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case45', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC45Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC45Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC45Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC45Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A treatment plant outfall. A town discharges 0.08 m3/s of treated sewage with a BOD5 of 30 mg/L and dissolved oxygen (DO) of 2.0 mg/L into a river carrying 4.0 m3/s with BOD5 2.0 mg/L and DO 8.4 mg/L. Assuming complete and instant mixing, find (i) the BOD5 and (ii) the DO immediately after mixing, and (iii) state two measures to reduce the effect of the discharge on the river. (10 marks)', 'Conservative quantities mix in proportion to flow. (i) BOD5 after mixing = (Qr x BODr + Qw x BODw)/(Qr + Qw) = (4.0 x 2.0 + 0.08 x 30)/(4.0 + 0.08) = 2.55 mg/L. (ii) DO after mixing = (4.0 x 8.4 + 0.08 x 2.0)/(4.08) = 8.27 mg/L; further oxygen will be used as the BOD is exerted downstream (oxygen sag). (iii) The impact can be reduced by improving treatment (higher BOD removal), by storing and releasing effluent when the river flow is high, by adding aeration or a cascade at the outfall, and by using a diffuser so that the effluent mixes quickly across the stream.', null, '[{"point": "Mass balance: C = (Qr Cr + Qw Cw)/(Qr + Qw)", "marks": 2.5}, {"point": "(i) BOD = (4.0 x 2.0 + 0.08 x 30)/4.08 = 2.55 mg/L", "marks": 2.5}, {"point": "(ii) DO = (4.0 x 8.4 + 0.08 x 2.0)/4.08 = 8.27 mg/L", "marks": 2.5}, {"point": "(iii) Better treatment before discharge; discharge at times of high river flow, cascade aeration, diffusers for better mixing", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case46', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC46Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC46Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC46Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC46Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A distribution ring around a market area. A closed loop of four pipes has head loss h = K Q|Q| (Q in m3/s, h in m). Assumed flows are positive clockwise: pipe 1 (K = 120, Q = +0.060); pipe 2 (K = 200, Q = +0.020); pipe 3 (K = 150, Q = -0.030); pipe 4 (K = 90, Q = -0.040). Perform one iteration of the Hardy Cross method and find the correction, the corrected flows and the head-loss imbalance after the correction. (10 marks)', 'Head losses with the assumed flows: +0.43, +0.08, -0.14, -0.14 m, so the loop imbalance is sum h = 0.23 m (it should be zero for a balanced network). The derivative sum 2K|Q| = 38.6. The correction applied to every pipe of the loop is dQ = -sum(K Q|Q|)/sum(2 K |Q|) = -(0.23)/38.6 = -0.0060 m3/s. Corrected flows (clockwise positive): 0.054, 0.014, -0.036, -0.046 m3/s. New head losses: +0.35, +0.04, -0.19, -0.19; sum = 0.00 m. The imbalance has fallen sharply; a second iteration would reduce it further. In a network with several loops each loop is corrected in turn, using the neighbours'' latest flows in shared pipes.', null, '[{"point": "Method: dQ = -(sum K Q|Q|)/(sum 2 K |Q|)", "marks": 2.5}, {"point": "sum h = 0.23 m; sum 2K|Q| = 38.6; dQ = -0.0060 m3/s", "marks": 3}, {"point": "Corrected flows: 0.054, 0.014, -0.036, -0.046", "marks": 2.5}, {"point": "New sum h = 0.00 m (smaller than 0.23); repeat until the imbalance is negligible", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case47', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC47Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC47Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC47Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC47Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A flow meter on a plant inlet main. A horizontal venturimeter has an inlet diameter of 250 mm and a throat diameter of 125 mm. A U-tube mercury (specific gravity 13.6) differential manometer connected between inlet and throat shows a deflection of 380 mm. With a coefficient of discharge of 0.97, find (i) the pressure-head difference between inlet and throat in metres of water, (ii) the discharge, and (iii) the velocities at inlet and throat. (10 marks)', '(i) For a mercury manometer reading x, the head difference is h = x (S_m/S_w - 1) = 0.38 x (13.6 - 1) = 4.788 m of water. (ii) a1 = pi x 0.25^2/4 = 0.04909 m2 and a2 = 0.01227 m2. From Bernoulli''s equation and continuity Q = Cd a1 a2 sqrt(2 g h)/sqrt(a1^2 - a2^2) = 0.97 x 0.04909 x 0.01227 x sqrt(2 x 9.81 x 4.788)/sqrt(2.410e-03 - 1.506e-04) = 0.11916 m3/s = 119.2 L/s. (iii) v1 = Q/a1 = 2.43 m/s and v2 = Q/a2 = 9.71 m/s. The pressure falls at the throat as velocity rises, which is what the manometer records; the diverging cone then recovers most of the pressure, so the permanent loss is small.', null, '[{"point": "(i) h = x (S/Sw - 1) = 0.38 x (13.6 - 1) = 4.788 m of water", "marks": 2.5}, {"point": "(ii) Q = Cd a1 a2 sqrt(2 g h)/sqrt(a1^2 - a2^2) = 119.2 L/s", "marks": 4.5}, {"point": "(iii) v1 = 2.43 m/s; v2 = 9.71 m/s", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case48', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC48Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC48Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC48Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC48Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Section B: answer any five of the six questions (10 marks each).

A river reach below a hydropower tailrace. A flood wave is routed through a river reach by the Muskingum method with K = 6 h, X = 0.2 and a routing interval dt = 3 h. The inflow ordinates (m3/s) at successive intervals are 20, 60, 140, 200, 160, 100, 60, 40, 30, 25; the initial outflow equals the initial inflow. Find the routing coefficients C0, C1 and C2, check that they add up to 1, and compute the outflow ordinates. State the effect of the reach on the peak. (10 marks)', 'The Muskingum relation is O2 = C0 I2 + C1 I1 + C2 O1. With K = 6, X = 0.2, dt = 3: denominator 2K(1 - X) + dt = 12.60. C0 = (3 - 2.40)/12.60 = 0.0476; C1 = (3 + 2.40)/12.60 = 0.4286; C2 = (9.60 - 3)/12.60 = 0.5238; their sum is 1.0. Starting from O = 20, the computed outflows are 20.0, 21.9, 43.9, 92.5, 141.8, 147.6, 123.0, 92.1, 66.8, 49.0 m3/s. The peak of 200 m3/s at the inlet becomes 147.6 m3/s at the outlet and occurs later: the reach attenuates and delays the flood wave because of channel storage, which is why flood peaks are lower downstream.', null, '[{"point": "Coefficients: C0 = (dt - 2KX)/(2K(1 - X) + dt); C1 = (dt + 2KX)/(2K(1 - X) + dt); C2 = (2K(1 - X) - dt)/(2K(1 - X) + dt)", "marks": 2.5}, {"point": "C0 = 0.0476, C1 = 0.4286, C2 = 0.5238; sum = 1.0", "marks": 2.5}, {"point": "Outflow: 20.0, 21.9, 43.9, 92.5, 141.8, 147.6, 123.0, 92.1, 66.8, 49.0", "marks": 3}, {"point": "Peak inflow 200 reduced to 147.6 m3/s and delayed (attenuation and lag)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'water-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Water Engineering): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-waternew2-case49', 1, null, null, (select id from public.specialisations where code = 'water-engineering'), null)
  returning id
)
insert into me_q select 'NC49Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC49Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC49Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC49Q1';
commit;

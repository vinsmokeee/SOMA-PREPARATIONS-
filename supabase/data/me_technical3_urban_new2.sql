-- ME Paper III (Technical, Urban Planning): new questions, batch 2: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'urban-planning', 'Urban Planning' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'urban-planning') is null then raise exception 'unknown specialisation urban-planning'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on population projection.
The census populations of a town were 20,000 in 2005, 26,000 in 2015 and 33,800 in 2025.

a) Project the population for 2035 by (i) the arithmetic increase method and (ii) the geometric increase method. (2 marks)', 'a) Increase in the two decades: 6,000 and 7,800. Arithmetic increase method: the average increase per decade is 6,900, so P(2035) = 33,800 + 6,900 = 40,700. Geometric increase method: growth in each decade was 30% and 30%, so the average rate is 30% per decade and P(2035) = 33,800 x 1.30 = 43,940.', null, '[{"point": "Arithmetic: increase per decade = (6,000 + 7,800)/2 = 6,900; P2035 = 33,800 + 6,900 = 40,700; geometric: growth rate per decade = 30%, P2035 = 33,800 x 1.30 = 43,940 (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-urbannew2-ns1', 1, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'NS1a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on population projection.
The census populations of a town were 20,000 in 2005, 26,000 in 2015 and 33,800 in 2025.

b) Project it by the incremental increase method. (2 marks)', 'b) Incremental increase method: the average increase x = 6,900; the increase itself grew by y = 7,800 - 6,000 = 1,800 per decade, so for n = 1 decade P = P0 + n x + n(n+1)/2 x y = 33,800 + 6,900 + 1,800 = 42,500.', null, '[{"point": "Incremental: x = 6,900; increments 6,000, 7,800 give y = 1,800; P = 33,800 + 6,900 + (1 x 2/2) x 1,800 = 42,500 (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-urbannew2-ns1', 2, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'NS1b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on population projection.
The census populations of a town were 20,000 in 2005, 26,000 in 2015 and 33,800 in 2025.

c) State one reason why the three answers differ and one limitation of mathematical projection. (1 mark)', 'c) The answers differ because each method assumes a different growth pattern: a fixed number added each decade, a fixed percentage rate, or an increase that itself grows. Mathematical methods only extend past trends; they do not consider migration, a new industry or institution, a road or a policy change, so planners compare them with cohort-component or economic base projections and adopt a range.', null, '[{"point": "Methods assume different growth patterns (constant increase, constant rate, rising increase); limitation: ignores migration, economic change, policy and planning events, so should be combined with cohort/ economic base methods and checked (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-urbannew2-ns1', 3, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'NS1c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the road hierarchy of a town.

a) Name the functional classes of urban roads and state the main function of each. (3 marks)', 'a) Urban roads are normally grouped into arterials, collectors (sub-arterials) and local streets. Arterials carry long and through trips between parts of the town at higher speed and capacity, with few junctions and limited direct access from plots. Collector roads gather traffic from local streets and deliver it to arterials, and also serve schools, markets and other neighbourhood facilities. Local streets give direct access to houses and shops; traffic is light and slow and priority is given to walking, play and parking.', null, '[{"point": "Arterial: long, through and inter-area movement, high capacity, limited access; sub-arterial/ collector: collects traffic from local streets and feeds arterials, serves access to neighbourhood facilities; local street: direct access to plots, low speed, low volume (cul-de-sacs, lanes) (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-urbannew2-ns2', 1, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'NS2a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the road hierarchy of a town.

b) Explain the trade-off between mobility and access that underlies the classification. (1 mark)', 'b) Mobility and access conflict: every driveway and junction on a road slows traffic and creates conflict points, so a road made for high flows should have few accesses, while a road made for access to property must keep speeds low. The hierarchy puts each function on the road type best suited to it.', null, '[{"point": "Roads giving high mobility (speed, flow) need few direct accesses; roads giving access to property must be slow; a single road cannot do both well (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-urbannew2-ns2', 2, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'NS2b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the road hierarchy of a town.

c) State one planning use of the hierarchy. (1 mark)', 'c) The class of a road decides its right-of-way, design speed, junction type, whether direct plot access is allowed, building setbacks and the traffic management and parking rules; it guides where land uses that generate much traffic are allowed.', null, '[{"point": "Used to set right-of-way width, design speed, access control, junction type, building frontage rules and traffic management (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-urbannew2-ns2', 3, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'NS2c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS2c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on solid waste management.

a) State the waste minimisation hierarchy (from most to least preferred) and give one example of each step in a town. (3 marks)', 'a) The hierarchy ranks options from the most to the least desirable: first avoid or reduce waste at the source (for example, shops and households stop using single-use plastic bags); then reuse (refilling bottles, using containers again); then recycle (paper, metal, glass and plastic separated and sent to recyclers); then recover value (composting of kitchen waste, biogas); and finally dispose of the remaining residue safely in an engineered landfill.', null, '[{"point": "Avoid/ reduce (e.g. refuse plastic bags, bring own bag) > reuse (bottles, containers) > recycle (paper, metal, glass, plastic collected separately) > recover energy/ resources (composting, biogas) > safe disposal (engineered landfill) as the last option (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Waste Prevention and Management Act of Bhutan 2009 (Chapter II, principle of the 3Rs and waste minimisation hierarchy; National Environment Commission as regulator) https://faolex.fao.org/docs/pdf/bhu97796.pdf ; https://leap.unep.org/en/countries/bt/national-legislation/waste-prevention-and-management-act-bhutan-2009 (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-urbannew2-ns3', 1, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'NS3a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on solid waste management.

b) Which Bhutanese law sets the principle of the 3Rs, and which agency regulates it? (1 mark)', 'b) The principle of the 3Rs and the waste minimisation hierarchy is set in the Waste Prevention and Management Act of Bhutan 2009, and the National Environment Commission is the regulatory authority that coordinates its implementation.', null, '[{"point": "Waste Prevention and Management Act of Bhutan 2009 (Section 11 3Rs and waste minimisation hierarchy); the National Environment Commission is the regulatory authority (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Waste Prevention and Management Act of Bhutan 2009 (Chapter II, principle of the 3Rs and waste minimisation hierarchy; National Environment Commission as regulator) https://faolex.fao.org/docs/pdf/bhu97796.pdf ; https://leap.unep.org/en/countries/bt/national-legislation/waste-prevention-and-management-act-bhutan-2009 (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-urbannew2-ns3', 2, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'NS3b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on solid waste management.

c) Name two functions in solid waste management that a thromde must plan for. (1 mark)', 'c) A thromde must plan, for example, segregation at source with door-to-door collection, transfer and transport vehicles, a composting or recycling facility, a landfill site with leachate control, street sweeping and public bins, and public awareness.', null, '[{"point": "e.g. household segregation and door-to-door collection, transfer and transport, composting/ recycling facility, landfill siting and management, awareness, bins and street sweeping (any two) (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Waste Prevention and Management Act of Bhutan 2009 (Chapter II, principle of the 3Rs and waste minimisation hierarchy; National Environment Commission as regulator) https://faolex.fao.org/docs/pdf/bhu97796.pdf ; https://leap.unep.org/en/countries/bt/national-legislation/waste-prevention-and-management-act-bhutan-2009 (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-urbannew2-ns3', 3, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'NS3c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on development control.
A plot of 800 m2 is in a zone where the permitted floor area ratio (FAR) is 2.0 and the maximum ground coverage is 50%.

a) Calculate the maximum total floor area and the maximum footprint of a building on this plot. (2 marks)', 'a) Floor area ratio = total floor area of all storeys / plot area. Maximum total floor area = 2.0 x 800 = 1,600 m2. Maximum footprint (ground coverage) = 50% of 800 = 400 m2.', null, '[{"point": "Total floor area = FAR x plot = 2.0 x 800 = 1,600 m2; footprint = 0.5 x 800 = 400 m2 (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-urbannew2-ns4', 1, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'NS4a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on development control.
A plot of 800 m2 is in a zone where the permitted floor area ratio (FAR) is 2.0 and the maximum ground coverage is 50%.

b) How many full storeys of the maximum footprint can be built, and what is the approximate building height if each storey is 3.2 m? (2 marks)', 'b) Number of storeys = 1,600/400 = 4. Height is about 4 x 3.2 = 12.8 m, which must also be checked against the height limit and setback rules of the zone.', null, '[{"point": "Storeys = 1,600/400 = 4; height = 4 x 3.2 = 12.8 m (check against the height limit) (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-urbannew2-ns4', 2, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'NS4b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on development control.
A plot of 800 m2 is in a zone where the permitted floor area ratio (FAR) is 2.0 and the maximum ground coverage is 50%.

c) State one reason for limiting FAR and one for limiting ground coverage. (1 mark)', 'c) FAR limits the intensity of development, and so the population and traffic on the plot and the load on water supply, sewerage and roads. Ground coverage limits how much of the plot is built, so that open space, light, air, tree planting and ground for rainwater infiltration remain.', null, '[{"point": "FAR controls density/ intensity of use and the load on roads, water and sewerage; ground coverage keeps open space, light, ventilation, drainage (permeable area) and setbacks (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-urbannew2-ns4', 3, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'NS4c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS4c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on housing in a growing town.

a) Explain three approaches that a government can use to improve housing for low-income families. (3 marks)', 'a) (i) In-situ upgrading improves services (water, drains, access, tenure) of existing poor settlements without moving people. (ii) Sites and services: the authority prepares plots with roads, water and drains, and families build their houses gradually, which lowers costs. (iii) Social or subsidised rental housing and housing finance schemes: public bodies build rental units or give low-interest loans or cooperative schemes to people who cannot buy at market prices. Land pooling and inclusionary rules (a share of units for low-income households) are other tools.', null, '[{"point": "Any three with explanation: in-situ upgrading of poorly serviced settlements; sites-and-services (serviced plots that families build on); government/ social/ subsidised rental housing; affordable housing programmes with finance support (low-interest loans, cooperatives); land pooling to supply serviced plots; inclusionary rules (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-urbannew2-ns5', 1, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'NS5a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on housing in a growing town.

b) What is the difference between housing need and effective housing demand? (1 mark)', 'b) Housing need is the number of adequate dwellings required for all households, including those who are overcrowded or poorly housed; effective demand is only that part of the need that families can pay for.', null, '[{"point": "Need = number of dwellings required for adequate housing for all households; effective demand = need backed by ability to pay (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-urbannew2-ns5', 2, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'NS5b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS5b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on housing in a growing town.

c) Why is rental housing important for a town with many young civil servants and migrants? (1 mark)', 'c) Young civil servants, students and migrants often do not own land and may stay only a few years; rental housing close to work gives them flexible and affordable options, reduces overcrowding and keeps workers in the town.', null, '[{"point": "Newcomers and young staff cannot afford to buy or have no land; rental gives flexible, near-job housing, supports labour mobility and reduces overcrowding/ informal rental (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-urbannew2-ns5', 3, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'NS5c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS5c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on hazard-sensitive urban planning.

a) Name four natural hazards that can affect a hill town in Bhutan and, for each, give one land-use planning measure. (3 marks)', 'a) Flood and flash flood: keep river banks and floodplains free of buildings through setbacks and use them as parks. Landslide on steep or unstable slopes: avoid building on them, require geotechnical studies, retaining structures and slope drainage. Earthquake: enforce seismic building codes, keep open spaces for assembly and safe routes, retrofit key buildings. Fire: provide fire access roads and hydrants and keep separation between closely built timber houses. Glacial lake outburst floods and windstorms matter in some valleys.', null, '[{"point": "Four hazards with measures (3 marks): flood/ flash flood - river setbacks, floodplain kept open; landslide/ unstable slope - no building on steep or unstable slopes, slope drainage and geotechnical study; earthquake - seismic building code, open spaces for assembly, retrofitting; fire - fire access roads, hydrants, separation distances; (also glacial lake outburst flood, windstorm)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Disaster Management Act of Bhutan 2013 (National Disaster Management Authority, Dzongkhag Disaster Management Committees) https://lpr.adb.org/resource/disaster-management-act-2013-bhutan ; https://leap.unep.org/en/countries/bt/national-legislation/disaster-management-act-bhutan-2013 (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-urbannew2-ns6', 1, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'NS6a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS6a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS6a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS6a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on hazard-sensitive urban planning.

b) Which Act establishes the National Disaster Management Authority, and what is the role of the Dzongkhag Disaster Management Committee? (1 mark)', 'b) The National Disaster Management Authority is established by the Disaster Management Act of Bhutan 2013; the Dzongkhag Disaster Management Committee coordinates preparedness and response at the dzongkhag level.', null, '[{"point": "Disaster Management Act of Bhutan 2013; the Dzongkhag committee coordinates disaster preparedness and response at dzongkhag level (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Disaster Management Act of Bhutan 2013 (National Disaster Management Authority, Dzongkhag Disaster Management Committees) https://lpr.adb.org/resource/disaster-management-act-2013-bhutan ; https://leap.unep.org/en/countries/bt/national-legislation/disaster-management-act-bhutan-2013 (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-urbannew2-ns6', 2, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'NS6b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS6b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on hazard-sensitive urban planning.

c) What is meant by a ''no-build zone''? (1 mark)', 'c) A no-build zone is land on which construction is not permitted, for example river banks, unstable slopes or land needed as a buffer, because of the danger to people and property or the need to protect it.', null, '[{"point": "An area where construction is prohibited because of hazard, risk or protection (river bank, steep slope, heritage/ buffer) (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Disaster Management Act of Bhutan 2013 (National Disaster Management Authority, Dzongkhag Disaster Management Committees) https://lpr.adb.org/resource/disaster-management-act-2013-bhutan ; https://leap.unep.org/en/countries/bt/national-legislation/disaster-management-act-bhutan-2013 (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-urbannew2-ns6', 3, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'NS6c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS6c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on public participation in planning.

a) List the eight rungs of Arnstein''s ladder of citizen participation from the bottom to the top and name the three groups into which they fall. (3 marks)', 'a) Arnstein (1969) described eight rungs. The lowest two, manipulation and therapy, are non-participation. The middle three, informing, consultation and placation, are degrees of tokenism, where people may hear and be heard but have no power to ensure that their views are used. The top three, partnership, delegated power and citizen control, are degrees of citizen power.', null, '[{"point": "Bottom to top: manipulation, therapy (non-participation); informing, consultation, placation (tokenism); partnership, delegated power, citizen control (citizen power) (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Arnstein, S. (1969) ''A Ladder of Citizen Participation'', Journal of the American Institute of Planners; eight rungs in three groups, as summarised at https://www.open.edu/openlearn/ocw/mod/oucontent/view.php?id=21024&section=4.1 (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-urbannew2-ns7', 1, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'NS7a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS7a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS7a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS7a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on public participation in planning.

b) Which rung would a one-day public hearing in which officials only announce a finished plan reach? Give a reason. (1 mark)', 'b) A hearing where officials only announce a finished plan is informing: information flows one way, and citizens have no chance to change the decision.', null, '[{"point": "Informing (tokenism): one-way flow of information, no chance to influence the plan (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Arnstein, S. (1969) ''A Ladder of Citizen Participation'', Journal of the American Institute of Planners; eight rungs in three groups, as summarised at https://www.open.edu/openlearn/ocw/mod/oucontent/view.php?id=21024&section=4.1 (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-urbannew2-ns7', 2, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'NS7b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS7b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on public participation in planning.

c) State one benefit of real participation in preparing a local area plan. (1 mark)', 'c) Real participation brings in local knowledge of land, hazards and needs and builds acceptance and ownership of the plan, so that there are fewer conflicts and implementation is easier.', null, '[{"point": "Better local knowledge, acceptance and ownership, fewer objections/ conflicts, easier implementation (1 mark)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Arnstein, S. (1969) ''A Ladder of Citizen Participation'', Journal of the American Institute of Planners; eight rungs in three groups, as summarised at https://www.open.edu/openlearn/ocw/mod/oucontent/view.php?id=21024&section=4.1 (search summary only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-urbannew2-ns7', 3, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'NS7c', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS7c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on urban finance.

a) List four sources of revenue of a municipal authority (thromde) and explain why own-source revenue is important. (3 marks)', 'a) Revenue sources of a municipality include property taxes on land and buildings, fees and user charges for services such as water and waste collection, licence and trade fees, income from renting municipal land and buildings, grants from the central government, and borrowing for capital projects. Own-source revenue is important because it gives the municipality independence in decisions, a steady income to operate and maintain services, and the ability to plan and borrow for investments.', null, '[{"point": "Four sources (e.g. property/ land and building taxes, fees and user charges for water/ waste, licences and trade fees, rents on municipal property, central government grants, loans); own-source revenue gives autonomy, predictability and ability to maintain services (3 marks)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-urbannew2-ns8', 1, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'NS8a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS8a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS8a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS8a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on urban finance.

b) What is ''land value capture''? Give one example of a tool. (2 marks)', 'b) Land value capture means that the public recovers part of the rise in land value created by public investment (new roads, water, a station) or by planning permission to build more. Tools include betterment levies, development charges, selling or leasing reserved plots, and land pooling and readjustment, in which owners give a share of land that is used for infrastructure and for sale to recover costs.', null, '[{"point": "Recovering for the public some of the increase in land value caused by public investment or planning decisions; tools: betterment levy, land pooling and readjustment (contribution of land), sale/ lease of reserved plots, development charges, auctioning extra FAR (2 marks)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-urbannew2-ns8', 2, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'NS8b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS8b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS8b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS8b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I: Planning movement in Town P
Town P is an imaginary border town of 60,000 people that is growing quickly. People make an average of 2.4 trips per person per day and 10% of daily trips fall in the busiest hour (peak hour). The modal split is: Walking 40%, Two-wheeler and car 30%, Taxi 10%, Bus 12%, Bicycle and other 8%. Buses have an effective capacity of 40 passengers, are on average 80% full over the peak hour, and each bus makes one trip per hour on the main route. Cars and two-wheelers carry 1.4 persons per vehicle on average. The thromde wants to raise the bus share to 25% and to reduce the demand for roadside parking. You are the planner.

a) Calculate the total daily trips and the peak-hour trips, and the number of persons travelling in the peak hour by each mode. Comment on what the modal split tells you about the town. (15 marks)', 'Daily trips = population x trips per person = 60,000 x 2.4 = 144,000. Peak-hour trips = 10% of this = 14,400. By mode in the peak hour: Walking 40% = 5,760; Two-wheeler and car 30% = 4,320; Taxi 10% = 1,440; Bus 12% = 1,728; Bicycle and other 8% = 1,152. Comment: nearly half of the trips are on foot or by bicycle, so the town is compact and the pedestrian network must be safe, continuous and well lit; yet the 30% of trips in cars and two-wheelers use most of the road space and parking, while the bus carries only 12%. Public transport is weak, so the town is exposed to congestion as it grows. The planning aim is to protect walking and cycling and shift car trips to buses.', null, '[{"point": "Daily trips = 60,000 x 2.4 = 144,000; peak-hour trips = 14,400", "marks": 4}, {"point": "Peak-hour persons by mode: Walking 5,760; Two-wheeler and car 4,320; Taxi 1,440; Bus 1,728; Bicycle and other 1,152", "marks": 5}, {"point": "Comment: 40% walking and bicycle/ other 8% show a compact town and need for safe footpaths; private vehicles 30% of trips take most road space; bus only 12% - weak public transport; walking is the base to protect", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-urbannew2-case1', 1, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'NC1Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I: Planning movement in Town P
Town P is an imaginary border town of 60,000 people that is growing quickly. People make an average of 2.4 trips per person per day and 10% of daily trips fall in the busiest hour (peak hour). The modal split is: Walking 40%, Two-wheeler and car 30%, Taxi 10%, Bus 12%, Bicycle and other 8%. Buses have an effective capacity of 40 passengers, are on average 80% full over the peak hour, and each bus makes one trip per hour on the main route. Cars and two-wheelers carry 1.4 persons per vehicle on average. The thromde wants to raise the bus share to 25% and to reduce the demand for roadside parking. You are the planner.

b) Calculate the number of buses needed in the peak hour now and at the target share, and explain how the thromde can make buses more attractive. (15 marks)', 'Bus passengers in the peak hour now = 14,400 x 12% = 1,728. Effective capacity per bus per hour = 40 x 80% = 32 passengers. Buses needed = 1,728/32 = 54.0, so 54 buses. At a 25% share, passengers = 3,600 and buses = 3,600/32 = 112.5, so 113 buses, which is 59 more. To attract riders the thromde should run reliable, frequent buses on a timetable, put stops and shelters within a short walk of homes, design routes that feed the centre and the main markets, give buses priority at junctions or on a lane in the peak, provide information and a simple fare system (integrated tickets), improve the footpaths to the stops, and make driving less attractive through parking charges and park-and-ride sites at the edge.', null, '[{"point": "Bus passengers now = 1,728; effective capacity per bus-hour = 40 x 0.8 = 32; buses = 1,728/32, i.e. 54", "marks": 5}, {"point": "At 25%: passengers = 3,600; buses = 3,600/32, i.e. 113 (an increase of 59)", "marks": 4}, {"point": "Measures: reliable timetable and frequency, bus stops and shelters near homes, route network feeding the centre, bus priority/ lanes at peak, fare integration, information, safe walking links, parking management/ charges to discourage cars, park-and-ride", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-urbannew2-case1', 2, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'NC1Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I: Planning movement in Town P
Town P is an imaginary border town of 60,000 people that is growing quickly. People make an average of 2.4 trips per person per day and 10% of daily trips fall in the busiest hour (peak hour). The modal split is: Walking 40%, Two-wheeler and car 30%, Taxi 10%, Bus 12%, Bicycle and other 8%. Buses have an effective capacity of 40 passengers, are on average 80% full over the peak hour, and each bus makes one trip per hour on the main route. Cars and two-wheelers carry 1.4 persons per vehicle on average. The thromde wants to raise the bus share to 25% and to reduce the demand for roadside parking. You are the planner.

c) Calculate the number of vehicles that travel in the peak hour by private vehicles and the parking space that would be needed if half of them park in the centre, taking 25 m2 per vehicle including aisles. Suggest a parking policy for the town centre. (15 marks)', 'Persons by car and two-wheeler in the peak hour = 4,320; at 1.4 persons per vehicle this is 3,086 vehicles. If half of them park in the centre: 1,543 vehicles x 25 m2 = 38,571 m2, which is about 3.9 hectares of the town centre, an expensive use of land that could otherwise be used for housing, shops or open space. A sensible policy: charge for parking and make the price higher in the core and at peak times so that short-stay users and shoppers get space; limit long-stay parking in the core; build shared or multi-level parking only if needed and place larger car parks at the edge with a bus link (park and ride); enforce rules so that footpaths and bus stops are not blocked; set maximum rather than minimum parking standards near bus stops; reserve spaces for the disabled and bicycle racks; use the revenue for buses and footpaths.', null, '[{"point": "Private trips = 4,320; vehicles = 4,320/1.4 = 3,086", "marks": 4}, {"point": "Half park in the centre: 1,543 vehicles x 25 m2 = 38,571 m2 = 3.9 ha", "marks": 4}, {"point": "Policy: price parking by location and time, limit long stay in the core, stand-alone and shared parking, park-and-ride/ edge parking, enforcement, no free parking on main streets, disabled and bicycle parking, maximum (not minimum) standards near bus stops, link revenue to transport improvements", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-urbannew2-case1', 3, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'NC1Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I: Planning movement in Town P
Town P is an imaginary border town of 60,000 people that is growing quickly. People make an average of 2.4 trips per person per day and 10% of daily trips fall in the busiest hour (peak hour). The modal split is: Walking 40%, Two-wheeler and car 30%, Taxi 10%, Bus 12%, Bicycle and other 8%. Buses have an effective capacity of 40 passengers, are on average 80% full over the peak hour, and each bus makes one trip per hour on the main route. Cars and two-wheelers carry 1.4 persons per vehicle on average. The thromde wants to raise the bus share to 25% and to reduce the demand for roadside parking. You are the planner.

d) Suggest three measures to improve safety for pedestrians in the town centre. (5 marks)', 'Three useful measures are: continuous, wide footpaths free of parked vehicles and shop displays so that people need not walk on the carriageway; marked crossings with refuge islands or signals where people really cross (near schools, markets and bus stops); and traffic calming such as narrowed lanes, raised crossings and a 30 km/h limit in the centre. Good lighting, and closing the busiest market street to vehicles at peak hours, also make walking safer and more pleasant.', null, '[{"point": "Any three with a reason (about 1.5 marks each): continuous, wide, unobstructed footpaths; safe crossings (zebra crossings, refuge islands, signals) at desire lines; traffic calming (speed humps, narrowed carriageway) and 30 km/h zones; street lighting; separation from parked vehicles; pedestrian-only streets at market hours", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-urbannew2-case1', 4, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'NC1Q4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'NC1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NC1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'NC1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II: Housing need in Town Q
Town Q is an imaginary town with 24,000 people. It is growing at 3.5000000000000004% per year, compounded, and is expected to continue so for 15 years. The average household has 4.2 persons. At present 600 households live in overcrowded or unsafe dwellings and must be rehoused. The thromde wants to provide housing for all additional households and the backlog. A gross residential density of 60 dwellings per hectare is proposed (including roads and open space). Most new households are young and have low or middle incomes, and many own no land.

a) Estimate the population after 15 years, the number of households now and then, and the total number of new dwellings required including the backlog. (10 marks)', 'Future population = 24,000 x (1 + 0.035)^15 = 24,000 x 1.675 = 40,208. Households now = 24,000/4.2 = 5,714; households after 15 years = 40,208/4.2 = 9,573; the increase is 3,859 households. Adding the backlog of 600, the town needs about 4,459 new dwellings (about 297 per year).', null, '[{"point": "Future population = 24,000 x (1.035)^15 = 40,208", "marks": 3}, {"point": "Households: now 5,714; future 9,573; increase 3,859", "marks": 4}, {"point": "Total need = 3,859 + 600 = 4,459 dwellings", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-urbannew2-case2', 1, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'NC2Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II: Housing need in Town Q
Town Q is an imaginary town with 24,000 people. It is growing at 3.5000000000000004% per year, compounded, and is expected to continue so for 15 years. The average household has 4.2 persons. At present 600 households live in overcrowded or unsafe dwellings and must be rehoused. The thromde wants to provide housing for all additional households and the backlog. A gross residential density of 60 dwellings per hectare is proposed (including roads and open space). Most new households are young and have low or middle incomes, and many own no land.

b) Calculate the land required at the proposed density, and compare it with the land needed at a higher density of 100 dwellings per hectare. Discuss the advantages and disadvantages of the higher density for this hill town. (15 marks)', 'Land at 60 dwellings per hectare = 4,459/60 = 74.3 ha. At 100 per hectare the land is 4,459/100 = 44.6 ha, a saving of 29.7 ha. Advantages of the higher density: less farmland, forest and steep slope is taken for building; roads, water pipes and sewers are shorter and cheaper per dwelling; more people live within walking distance of services and bus stops; and the cost per unit is lower. Disadvantages: taller buildings on hill slopes need stronger structure and care for earthquakes and fire; water, sewer and school capacity must be raised; there is less open space and privacy and the traditional character of low-rise Bhutanese settlements may be lost; and people may not accept apartment living. A medium density near the centre and bus routes, with lower density at the edge, is a good compromise.', null, '[{"point": "Land at 60 dwellings/ha = 4,459/60 = 74.3 ha", "marks": 4}, {"point": "Land at 100/ha = 4,459/100 = 44.6 ha; saving 29.7 ha", "marks": 4}, {"point": "Advantages: saves farmland/ forest/ steep slopes, shorter infrastructure, walkable, supports public transport, lower cost per unit", "marks": 3.5}, {"point": "Disadvantages: taller buildings and need for lifts/ structural control on slopes, pressure on services, loss of privacy/ open space/ traditional character, fire and seismic safety, social acceptance", "marks": 3.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-urbannew2-case2', 2, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'NC2Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II: Housing need in Town Q
Town Q is an imaginary town with 24,000 people. It is growing at 3.5000000000000004% per year, compounded, and is expected to continue so for 15 years. The average household has 4.2 persons. At present 600 households live in overcrowded or unsafe dwellings and must be rehoused. The thromde wants to provide housing for all additional households and the backlog. A gross residential density of 60 dwellings per hectare is proposed (including roads and open space). Most new households are young and have low or middle incomes, and many own no land.

c) The thromde proposes the following mix of the new dwellings: Affordable (low-income) 40%, Middle-income 45%, Higher-income 15%. Calculate the number of dwellings in each category and recommend four measures to make the affordable dwellings really affordable and well located. (15 marks)', 'Numbers of dwellings: Affordable (low-income) 40% = 1,784; Middle-income 45% = 2,007; Higher-income 15% = 669. To keep the affordable dwellings affordable and well located the thromde can: (1) use land pooling to create serviced plots and reserve a share of the pooled land for affordable housing, so that land cost does not push prices up; (2) provide rental housing and support housing cooperatives for people who cannot buy; (3) work with banks on long-term, low-interest finance and subsidy for first-time owners; (4) allow small core houses on standard plots that families extend as their incomes grow, built with local materials and simple designs; and (5) require a share of affordable units in every large scheme and place them close to jobs, schools and bus routes so that low transport cost adds to affordability.', null, '[{"point": "Numbers: Affordable (low-income) 1,784; Middle-income 2,007; Higher-income 669", "marks": 4}, {"point": "Measures (any four with a reason, about 2.75 marks each): land pooling to supply serviced plots with a reserved share for affordable use; rental housing and cooperatives; subsidised or long-term low-interest housing finance; standard small plots with core houses that grow; inclusionary rule (share of units in every large scheme); locate near jobs and bus routes; use of local materials and low-cost designs; transfer of FAR", "marks": 11}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-urbannew2-case2', 3, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'NC2Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II: Housing need in Town Q
Town Q is an imaginary town with 24,000 people. It is growing at 3.5000000000000004% per year, compounded, and is expected to continue so for 15 years. The average household has 4.2 persons. At present 600 households live in overcrowded or unsafe dwellings and must be rehoused. The thromde wants to provide housing for all additional households and the backlog. A gross residential density of 60 dwellings per hectare is proposed (including roads and open space). Most new households are young and have low or middle incomes, and many own no land.

d) Describe how the thromde should involve the residents in preparing the housing plan and how it can finance the plan. (10 marks)', 'Participation: the thromde should survey the households, hold meetings in each ward, invite representatives of low-income families, women, youth and renters, show the draft plan and record how comments changed it, so that people are partners and not only informed. Finance: a mix of central government support, the thromde''s own revenue, income from selling or leasing the plots reserved in land pooling schemes (land value capture), loans from banks and housing finance institutions, contributions from cooperatives and the families themselves, and private developers under agreed rules for affordable units.', null, '[{"point": "Participation: community meetings, household survey, representatives of low-income groups, women, youth; real influence (partnership rather than information only); feedback on draft", "marks": 5}, {"point": "Finance: central government grants, thromde own revenue and land value capture (sale of reserved plots), housing finance institutions/ banks, cooperatives, PPP and beneficiary contribution", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-urbannew2-case2', 4, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'NC2Q4', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'NC2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'NC2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'NC2Q4';
commit;

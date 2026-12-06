-- ME Paper III (Technical, Beautification Officer): new questions, batch 2: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'beautification-officer', 'Beautification Officer' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'beautification-officer') is null then raise exception 'unknown specialisation beautification-officer'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Garden plants are grouped by their life cycle.

a) Differentiate annuals, biennials and perennials, with one flower example of each. (3 marks)', 'a) An annual germinates, flowers, sets seed and dies within one growing season, for example marigold, petunia or zinnia. A biennial makes only leaves and roots in the first year and flowers in the second year before it dies, for example foxglove or sweet william. A perennial lives for several years and flowers again each season, for example chrysanthemum, canna, dahlia or rose.', null, '[{"point": "Annual: completes the life cycle (seed to seed) in one season; e.g. marigold, petunia, zinnia (1)", "marks": 1}, {"point": "Biennial: vegetative growth in the first year, flowers and dies in the second; e.g. foxglove, sweet william, hollyhock (1)", "marks": 1}, {"point": "Perennial: lives for more than two years, flowers year after year; e.g. chrysanthemum, rose, canna, dahlia (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns1', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS1a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Garden plants are grouped by their life cycle.

b) State two advantages of using perennials in public landscaping. (2 marks)', 'b) Perennials do not need to be replanted every year, which saves the cost of seedlings and labour for the thromde or dzongkhag. Their established root systems give a stable planting that tolerates drought better and suppresses weeds, and they return with dependable seasonal colour.', null, '[{"point": "No yearly replanting, saving labour, seedlings and money (1)", "marks": 1}, {"point": "Established roots give a stable bed, resistance to drought and weeds, reliable seasonal colour (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns1', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS1b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A new lawn is to be made in a public park of 200 square metres.

a) Describe the steps for establishing a lawn from seed. (3 marks)', 'a) Clear the site of weeds, roots and stones, dig or till it, level it with a slight slope for drainage and mix in compost and a base fertiliser. Rake the surface to a fine tilth, sow the seed evenly (about 40 g per square metre, i.e. 8 kg for 200 square metres), rake lightly to cover it and roll. Keep the soil moist with a fine spray until the seedlings emerge, and do the first mowing when the grass is about 7 to 8 cm high, removing no more than one third of the height.', null, '[{"point": "Clear weeds and stones, dig, level and add compost/ fertiliser (1)", "marks": 1}, {"point": "Rake fine, sow evenly at the recommended seed rate (e.g. 40 g/m2), lightly rake in and roll (1)", "marks": 1}, {"point": "Water lightly and regularly until germination, first mowing at about 7-8 cm (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns2', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS2a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A new lawn is to be made in a public park of 200 square metres.

b) Calculate the seed needed and state two routine maintenance operations for the lawn. (2 marks)', 'b) Seed = 40 x 200 = 8000 g = 8 kg (rate assumed for the problem). Routine work: mowing at the correct height, watering early in the day, feeding with a nitrogen fertiliser, weeding, aerating compacted soil and top-dressing with sand and compost.', null, '[{"point": "Seed = 40 g/m2 x 200 m2 = 8000 g = 8 kg (1)", "marks": 1}, {"point": "Any two: regular mowing, watering, top-dressing/ fertilising, weeding, aeration (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns2', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS2b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Hedges and topiary are used in formal landscaping.

a) State the purposes of a hedge in a landscape. (2.5 marks)', 'a) A hedge marks a boundary, screens an unpleasant view and gives privacy, shelters from wind, reduces dust and noise, provides a green background for flower beds and a home for birds and insects, and can guide people along a path.', null, '[{"point": "Boundary/ screen for privacy and wind (1)", "marks": 1}, {"point": "Noise and dust barrier, wildlife habitat, background for flower beds, direction of movement (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns3', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS3a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Hedges and topiary are used in formal landscaping.

b) Describe the correct way to trim a formal hedge and why it is wider at the base. (2.5 marks)', 'b) Trim regularly during the growing season with sharp clean shears or a hedge trimmer, using a string line or frame to keep the top level, and remove the cuttings. The sides are cut with a slight slope so that the base is wider than the top; then sunlight reaches the lower branches and the hedge remains thick down to the ground instead of becoming bare and open at the bottom.', null, '[{"point": "Trim in the growing season, regularly, with sharp shears; use a line/ guide for a straight top (1)", "marks": 1}, {"point": "Slightly wider base (A-shape) lets light reach the lower branches so the hedge stays dense to the ground (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns3', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS3b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Propagation of ornamental plants.

a) Distinguish sexual and asexual propagation and name two asexual methods. (2.5 marks)', 'a) Sexual propagation uses seeds, which come from fertilisation and give plants that may vary from the parent. Asexual (vegetative) propagation uses a part of the parent plant such as cuttings, layering, division of clumps, budding or grafting, and the new plants are identical to the parent.', null, '[{"point": "Sexual: by seed, offspring vary (1)", "marks": 1}, {"point": "Asexual: parts of the plant (cuttings, layering, division, budding/ grafting) give identical plants (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns4', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS4a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Propagation of ornamental plants.

b) Describe how a hardwood or semi-hardwood stem cutting of a shrub is prepared and rooted. (2.5 marks)', 'b) Select a healthy shoot, cut about 15 to 20 cm with three or four nodes using a sharp knife, making a slanting cut just below a node, and remove the lower leaves. Dip the base in a rooting hormone, set it in a well-drained medium such as sand and cocopeat, firm it, and keep it moist, shaded and humid (for example under a polythene cover) until roots appear, then harden the plant and pot it.', null, '[{"point": "Cut 15-20 cm with 3-4 nodes, cut below a node, remove lower leaves (1)", "marks": 1}, {"point": "Dip in rooting hormone, plant in sand/ cocopeat mixture, keep moist, shaded and humid until roots form (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns4', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS4b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Potted plants and containers are used on balconies, entrances and in public squares.

a) State the properties of a good potting mixture. (2.5 marks)', 'a) A potting mixture must be light enough to allow roots to breathe and drain freely, yet hold enough moisture; it should contain organic matter (compost, leaf mould) for nutrients, be free of weeds, pests and diseases, and have a suitable pH. A common mixture is garden soil, sand and compost or cocopeat in about equal parts.', null, '[{"point": "Light and well drained, but holds moisture (1)", "marks": 1}, {"point": "Rich in organic matter and nutrients, free of weeds, pests and disease, suitable pH (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns5', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS5a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS5a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS5a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Potted plants and containers are used on balconies, entrances and in public squares.

b) Give three points to follow when repotting a plant. (2.5 marks)', 'b) Water the plant before repotting so the root ball comes out whole, loosen or trim roots that circle, and select a pot a little larger than the old one with a drainage hole covered by a piece of broken pot. Fill with fresh mixture, firm gently, water well and keep the plant in light shade for a few days.', null, '[{"point": "Water the plant first; remove gently and loosen/ trim circling roots (1)", "marks": 1}, {"point": "Choose a pot slightly larger with a drainage hole and crock (1)", "marks": 1}, {"point": "Fill, firm, water, keep in shade for a few days (0.5)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns5', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS5b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS5b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS5b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A municipality wants to make compost from the garden waste of its parks.

a) Describe how compost is made in a pit or heap. (3 marks)', 'a) Collect leaves, grass cuttings, pruned twigs and flower waste, chop the large pieces, and build a heap or pit in layers of fresh green material (rich in nitrogen) and dry brown material (rich in carbon), with a little soil or old compost to add microbes. Keep it as moist as a squeezed sponge, turn it every two or three weeks to supply air and mix the material; after about two to three months it becomes dark, crumbly and earthy-smelling.', null, '[{"point": "Layers of green (nitrogen-rich) and brown (carbon-rich) material, chopped (1)", "marks": 1}, {"point": "Keep moist and aerated; turn the heap every 2-3 weeks (1)", "marks": 1}, {"point": "Ready in about 2-3 months when dark, crumbly and earthy-smelling (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns6', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS6a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS6a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS6a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS6a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A municipality wants to make compost from the garden waste of its parks.

b) State two benefits of compost for park soils and two materials that should not go into the heap. (2 marks)', 'b) Compost improves soil structure, water retention and aeration, supplies nutrients slowly and feeds soil organisms, reducing the need for chemical fertilisers. Do not add plastic, meat or cooked food (they attract animals), diseased plants or weeds carrying seed.', null, '[{"point": "Benefits: improves soil structure and water holding, supplies nutrients and feeds soil life (1)", "marks": 1}, {"point": "Avoid: meat/ cooked food, diseased plants, weeds with seeds, plastics (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns6', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS6b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS6b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS6b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS6b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Integrated pest management (IPM) in flower beds.

a) Explain the principle of IPM. (2 marks)', 'a) IPM combines cultural, physical, biological and, only when necessary, chemical methods to keep pests and diseases below the level that causes damage, rather than aiming to kill every insect. The garden is monitored regularly and action is taken when a threshold is reached; chemical pesticides are the last resort.', null, '[{"point": "Combines several methods to keep pests below damaging level rather than killing all (1)", "marks": 1}, {"point": "Monitoring first; chemicals as the last choice (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns7', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS7a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS7a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS7a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS7a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Integrated pest management (IPM) in flower beds.

b) Describe three non-chemical control methods. (3 marks)', 'b) Cultural: choose resistant varieties, give the plants proper spacing and balanced fertiliser, rotate beds, and remove and destroy diseased leaves. Physical: hand-pick caterpillars, use sticky traps and nets. Biological: protect and encourage natural enemies such as ladybird beetles, lacewings and birds, and use botanical sprays such as neem oil, which are safer for pollinators.', null, '[{"point": "Cultural: healthy soil, correct spacing, crop rotation, removing diseased parts, resistant varieties (1)", "marks": 1}, {"point": "Physical/ mechanical: hand picking, traps, nets (1)", "marks": 1}, {"point": "Biological: natural enemies (ladybirds), neem products, encouraging birds (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns7', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS7b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS7b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS7b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS7b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Rose plants in a town garden.

a) When and how are rose bushes pruned? (3 marks)', 'a) Hybrid tea and similar roses are pruned in late winter, when the plants are still dormant and before new buds break. First remove dead, diseased and weak stems and those that cross, then shorten the healthy canes, cutting about 5 mm above an outward-facing bud with a clean slanting cut so that water runs off. Use sharp, clean secateurs, seal large cuts with a protective paste and give manure and water after pruning.', null, '[{"point": "At the end of the dormant/ cold season, before new growth in spring (1)", "marks": 1}, {"point": "Remove dead, diseased, weak and crossing stems; cut 5 mm above an outward-facing bud with a slanting cut (1)", "marks": 1}, {"point": "Use clean sharp secateurs; apply paste to large cuts; feed and water after pruning (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns8', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS8a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS8a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS8a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS8a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Rose plants in a town garden.

b) Name two common rose diseases and their control. (2 marks)', 'b) Black spot appears as black spots on leaves which then fall; collect and destroy fallen leaves, water at the base rather than on the leaves and use a recommended fungicide if severe. Powdery mildew forms a white powder on young leaves and buds; allow air movement through the bush, avoid overcrowding, and spray sulphur or another fungicide.', null, '[{"point": "Black spot (fungal) - remove fallen leaves, spray fungicide, water at the base (1)", "marks": 1}, {"point": "Powdery mildew - good air movement, sulphur/ fungicide spray, avoid crowding (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns8', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS8b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS8b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS8b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS8b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Orchids are popular ornamental plants in the Himalayan region.

a) Differentiate epiphytic (e.g. Dendrobium) and terrestrial orchids and their growing media. (2.5 marks)', 'a) Epiphytic orchids such as Dendrobium and Vanda grow on tree trunks and branches, hold on with aerial roots and need a very open, fast-draining medium such as bark pieces, charcoal, moss or coconut husk in a basket or on a log. Terrestrial orchids such as Cymbidium and Paphiopedilum grow in the ground and need a loose, humus-rich mixture of soil, sand and leaf mould.', null, '[{"point": "Epiphytic: grow on trees, aerial roots; medium: bark, charcoal, moss, coconut husk (1.25)", "marks": 1.25}, {"point": "Terrestrial: grow in soil; medium: loose humus-rich soil with sand and leaf mould (1.25)", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns9', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS9a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS9a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS9a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS9a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Orchids are popular ornamental plants in the Himalayan region.

b) State the general growing conditions required by orchids. (2.5 marks)', 'b) Most orchids need bright but filtered light (shade net of about 50 percent), high humidity with good air movement, regular watering without water standing around the roots, and a temperature range suited to the type (cool-growing types such as Cymbidium for higher altitudes, warm-growing ones for the lowlands). They are fed lightly with a balanced fertiliser at a weak strength.', null, '[{"point": "Light: bright, filtered (not direct harsh sun) (1)", "marks": 1}, {"point": "Humidity and water: high humidity, good air movement, water without waterlogging (1)", "marks": 1}, {"point": "Temperature suited to the type and light feeding with balanced fertiliser (0.5)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns9', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS9b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS9b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS9b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS9b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Bulbous flowers such as lilies and gladiolus are planted in spring.

a) Explain how bulbs, corms and tubers differ, with one example of each. (3 marks)', 'a) A bulb (lily, tulip) is a short stem surrounded by fleshy leaf scales that store food. A corm (gladiolus) is a swollen, solid base of the stem covered with dry scale leaves. A tuber or tuberous root (dahlia, potato) is a swollen underground stem or root that has buds (''eyes'') from which new shoots grow; canna grows from a rhizome.', null, '[{"point": "Bulb: fleshy scales around a short stem; e.g. lily, onion/ tulip (1)", "marks": 1}, {"point": "Corm: swollen solid stem base; e.g. gladiolus (1)", "marks": 1}, {"point": "Tuber: swollen underground stem/ root with eyes; e.g. dahlia tuberous root, canna rhizome (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns10', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS10a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS10a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS10a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS10a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Bulbous flowers such as lilies and gladiolus are planted in spring.

b) Give two rules for planting bulbs and how to treat them after flowering. (2 marks)', 'b) Plant in well-drained soil at a depth of two to three times the height of the bulb with the pointed end up, spacing them according to size. After flowering remove the dead flower, but leave the leaves to turn yellow naturally because they feed the bulb for next year; then lift and store the bulbs of tender species in a dry, cool place.', null, '[{"point": "Plant at depth of about 2-3 times the bulb height in well-drained soil, pointed end up (1)", "marks": 1}, {"point": "After flowering leave the leaves till they yellow so the bulb stores food; then lift, dry and store if needed (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns10', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS10b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS10b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS10b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS10b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Cut flowers must reach the market in good condition.

a) State four points for harvesting cut flowers. (2.5 marks)', 'a) Cut flowers in the cool of the early morning or evening, when the stems are full of water; pick each kind at the right stage (for example roses when the first petals begin to open, gladiolus when the lowest florets show colour); use sharp, clean knives or secateurs and cut at a slant; put the stems in clean water immediately and keep them in the shade.', null, '[{"point": "Harvest in cool hours (early morning or evening) (0.75)", "marks": 0.75}, {"point": "Correct stage of opening for each flower (0.75)", "marks": 0.75}, {"point": "Use sharp clean tools and cut stems at an angle (0.5)", "marks": 0.5}, {"point": "Put stems in clean water at once, keep in shade (0.5)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns11', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS11a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS11a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS11a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS11a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Cut flowers must reach the market in good condition.

b) Explain how post-harvest life can be extended. (2.5 marks)', 'b) Cool the flowers quickly and store them in a cold room, because low temperature slows respiration and ageing; stand them in a solution of sugar, an acidifier and a biocide, remove leaves that would be under water and recut the stems; grade and pack them carefully to avoid damage and move them in a cool vehicle; keep them away from ripening fruit and smoke, which release ethylene.', null, '[{"point": "Pre-cooling and cold storage (about 2-4 C for many flowers) (1)", "marks": 1}, {"point": "Preservative solution (sugar, acidifier, biocide); remove lower leaves; recut stems (1)", "marks": 1}, {"point": "Careful grading, packing and transport; avoid ethylene (0.5)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns11', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS11b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS11b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS11b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS11b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Flower arrangements are made for offices, hotels and events.

a) State the basic principles of flower arrangement. (3 marks)', 'a) A good arrangement has balance (visual weight spread symmetrically or asymmetrically), proportion and scale (flowers about one and a half times the height of the container, and the arrangement suited to the place), rhythm that leads the eye through the design, harmony and unity of colours and forms with some contrast for interest, and a focal point, usually the largest or brightest flower near the centre.', null, '[{"point": "Balance, proportion/ scale, rhythm (1)", "marks": 1}, {"point": "Harmony/ unity and contrast of colour, texture and form (1)", "marks": 1}, {"point": "Focal point/ emphasis, with the container and the setting matched (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns12', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS12a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS12a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS12a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS12a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Flower arrangements are made for offices, hotels and events.

b) Describe how a simple vase arrangement is made using a floral foam block or water vase. (2 marks)', 'b) Cut and condition the stems, soak the foam block in water and fit it in the container below the rim. Place the tallest line stems first to set the outline, then the main (mass) flowers around the focal area, and finally the fillers and foliage; turn the arrangement to check the shape from all sides and keep it topped up with clean water.', null, '[{"point": "Condition flowers, soak foam, fix in container; place line flowers first (1)", "marks": 1}, {"point": "Add mass and filler flowers and foliage, check from all sides, top up water (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns12', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS12b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS12b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS12b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS12b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A grower is planning a polyhouse (greenhouse) for cut flowers at an altitude where winters are cold.

a) List the advantages of protected cultivation for flower production. (2.5 marks)', 'a) A polyhouse protects the crop from frost, heavy rain, wind and hail, allows production in the off season and all year round, gives better quality stems and higher yield, makes it easier to control temperature, humidity and pests, saves water with drip irrigation, and gives higher income from a small area.', null, '[{"point": "Year-round production and protection from frost, rain and hail (1)", "marks": 1}, {"point": "Better quality and yield, control of temperature, humidity and pests (1)", "marks": 1}, {"point": "Efficient use of water and inputs; higher income per unit area (0.5)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns13', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS13a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS13a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS13a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS13a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A grower is planning a polyhouse (greenhouse) for cut flowers at an altitude where winters are cold.

b) State four design or management points for a polyhouse in a cold hilly area. (2.5 marks)', 'b) Place the polyhouse on well-drained, sunny land with the ridge oriented to take the most winter sun, use a strong frame that can bear wind and snow load, cover it with UV-stabilised polythene (double layer or thermal screen in winter), provide roof and side vents for cooling and to reduce humidity and fungal disease, and install drip irrigation, raised beds, footbaths and regular monitoring of pests.', null, '[{"point": "Orientation and slope to capture winter sun; strong frame for wind/ snow (0.75)", "marks": 0.75}, {"point": "UV-stabilised polyethylene sheet, double layer for insulation (0.75)", "marks": 0.75}, {"point": "Ventilation (side/ roof vents) to avoid overheating and disease (0.5)", "marks": 0.5}, {"point": "Drip irrigation, beds, hygiene/ pest monitoring (0.5)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns13', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS13b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS13b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS13b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS13b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Trees are to be planted along the streets of a town.

a) State the qualities of a good street tree. (3 marks)', 'a) A street tree should be suited to the local climate and altitude (native or well adapted), be hardy against pollution, compacted soil and dry spells, have strong wood that does not break easily, roots that do not damage pavements and drains, no thorns, heavy messy fruit or poisonous parts, a pleasing shape with flowers or colourful foliage, and a height and spread that fit below overhead cables.', null, '[{"point": "Suitable to the local climate and altitude, preferably native or well-adapted (1)", "marks": 1}, {"point": "Strong wood, non-messy fruit, non-invasive roots, no thorns or poisonous parts (1)", "marks": 1}, {"point": "Attractive form, flowers or foliage, shade; tolerant of pollution and compact soil; moderate height under power lines (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns14', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS14a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS14a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS14a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS14a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Trees are to be planted along the streets of a town.

b) Calculate the number of trees needed for both sides of a 450 m road at 6 m spacing, and state the minimum care in the first year. (2 marks)', 'b) Trees per side = 450 / 6 + 1 = 76, so both sides need 152 trees (plus a few extra for replacement). In the first year protect each sapling with a stake and guard, water it in dry spells, mulch and weed around it, and replace those that die.', null, '[{"point": "Per side = 450/6 + 1 = 76; both sides = 152 trees (1)", "marks": 1}, {"point": "Staking/ tree guards, watering in dry spells, mulching, weeding, replacing dead plants (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns14', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS14b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS14b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS14b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS14b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The first step of any landscape project is the site analysis.

a) List four site factors recorded in a site analysis. (2.5 marks)', 'a) A survey records the size and shape of the site, its slope and drainage, the soil type and pH, the sun and shade pattern, wind direction and rainfall, existing trees and structures worth keeping, underground and overhead services, access points and views, and the needs of the users and any regulations.', null, '[{"point": "Topography/ slope, soil, drainage (0.75)", "marks": 0.75}, {"point": "Climate: sun, shade, wind, rainfall (0.75)", "marks": 0.75}, {"point": "Existing vegetation, buildings, utilities, access (0.5)", "marks": 0.5}, {"point": "Views, users'' needs and legal restrictions (0.5)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns15', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS15a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS15a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS15a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS15a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The first step of any landscape project is the site analysis.

b) Name the stages from site analysis to the finished landscape. (2.5 marks)', 'b) After the site analysis the designer prepares a concept (bubble diagram) and master plan, and then the detailed drawings with the plant list and quantities; a cost estimate is prepared and approved; the work follows in order: setting out, earthwork and drainage, hard landscape (paths, walls, steps), soil preparation, planting and finishing, and then a maintenance schedule.', null, '[{"point": "Concept/ master plan and detailed design with plant schedule (1)", "marks": 1}, {"point": "Cost estimate and approval, tender/ work (0.75)", "marks": 0.75}, {"point": "Construction: levelling, hard landscape, soil, planting; then maintenance (0.75)", "marks": 0.75}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns15', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS15b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS15b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS15b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS15b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Hard landscape elements in a hilly town park.

a) Name four hard landscape elements and the purpose of each. (2.5 marks)', 'a) Paths and steps provide safe movement and connect different parts of the park; retaining walls hold up the soil on slopes and create flat terraces; drains and swales collect and carry rainwater so that the soil is not eroded; seats, railings, lights and signs give comfort, safety and information.', null, '[{"point": "Paths/ steps - movement and access (0.625)", "marks": 0.625}, {"point": "Retaining wall - hold soil on slopes, make terraces (0.625)", "marks": 0.625}, {"point": "Drains/ swales - carry rainwater safely (0.625)", "marks": 0.625}, {"point": "Seating, railings, lighting, signs - comfort, safety, information (0.625)", "marks": 0.625}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns16', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS16a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS16a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS16a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS16a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Hard landscape elements in a hilly town park.

b) Explain how a stone retaining wall of 1.2 m height should be built to stay stable. (2.5 marks)', 'b) Dig a firm foundation trench below the surface level, lay the largest stones at the base and slope the wall slightly backwards (batter), bonding the stones so that the joints do not line up. Backfill behind the wall with gravel and provide weep holes or a drain pipe, so that water does not build up pressure behind the wall and push it over.', null, '[{"point": "Firm foundation below the surface, batter (leaning back), larger stones at bottom, bonded joints (1.25)", "marks": 1.25}, {"point": "Drainage behind the wall: weep holes, gravel backfill, so water pressure is not built up (1.25)", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns16', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS16b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS16b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS16b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS16b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A park uses irrigation to keep its plants healthy.

a) Compare drip and sprinkler irrigation. (3 marks)', 'a) Drip irrigation delivers water slowly through emitters directly to the root zone of plants, so there is little loss by evaporation or runoff and it uses much less water; it suits flower beds, shrubs, trees and containers, but needs filtered water to avoid clogging. Sprinklers spray the water in the air like rain and are used for lawns and large open areas; they cover a wide area quickly, but water is lost to wind and evaporation and the leaves stay wet, which can encourage disease.', null, '[{"point": "Drip: water drop by drop to the root zone, saves 40-60 % water, suited to beds, shrubs, containers, clogging if water unfiltered (1.5)", "marks": 1.5}, {"point": "Sprinkler: spray like rain, suits lawns and large flat areas, loses water by wind/ evaporation (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns17', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS17a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS17a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS17a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS17a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A park uses irrigation to keep its plants healthy.

b) A drip system serves 100 plants, each with an emitter of 2 litres per hour, running 1.5 hours. How much water is used in one irrigation? (2 marks)', 'b) Each plant gets 2 L/h x 1.5 h = 3 litres, so the total is 100 x 3 = 300 litres per irrigation.', null, '[{"point": "Water per plant = 2 x 1.5 = 3 litres (1)", "marks": 1}, {"point": "Total = 100 x 3 = 300 litres (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns17', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS17b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS17b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS17b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS17b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Rainwater harvesting for the watering of a garden.

a) A roof of 80 square metres receives 1200 mm of rain a year. With a runoff coefficient of 0.8, calculate the volume that can be collected in a year. (3 marks)', 'a) Volume = roof area x rainfall x runoff coefficient = 80 m2 x 1.2 m x 0.8 = 76.8 m3, which is 76,800 litres a year (before losses in the first flush and overflow).', null, '[{"point": "Volume = area x rainfall x coefficient (1)", "marks": 1}, {"point": "= 80 x 1.2 x 0.8 = 76.8 m3 (1)", "marks": 1}, {"point": "= 76,800 litres (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns18', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS18a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS18a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS18a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS18a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Rainwater harvesting for the watering of a garden.

b) Name the main parts of a simple roof rainwater system and one use of the stored water in a park. (2 marks)', 'b) A roof catchment, gutters, a downpipe with a screen and first-flush diverter to take the dirty first water, a covered storage tank with an overflow and tap. The stored water can be used for watering the nursery, flower beds and lawns in the dry months.', null, '[{"point": "Roof catchment, gutters, down pipe with filter/ first-flush diverter, storage tank with overflow (1.5)", "marks": 1.5}, {"point": "Use: irrigation of nursery, beds and lawn in the dry season (0.5)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns18', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS18b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS18b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS18b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS18b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Soil testing before planting a new garden.

a) Describe how a soil sample is collected for testing. (2 marks)', 'a) Walk across the site in a zig-zag pattern and, after clearing surface litter, take eight to ten small samples from the depth of the roots (about 15 to 20 cm) with a spade or auger. Mix them well in a clean bucket, reduce the mixture by quartering to about half a kilogram, label it with the site and date and send it to a soil laboratory.', null, '[{"point": "Take 8-10 small samples at 15-20 cm depth from different spots (zig-zag), remove surface litter (1)", "marks": 1}, {"point": "Mix, quarter to about half kg, label and send to the laboratory (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns19', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS19a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS19a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS19a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS19a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Soil testing before planting a new garden.

b) A soil has a pH of 5.0. State its effect on plants and one way to correct it, and one way to correct a soil with pH 8.5. (3 marks)', 'b) A pH of 5.0 is acidic; phosphorus, calcium and magnesium become less available and aluminium or manganese may be toxic, so many flowers grow poorly. It is corrected by applying agricultural lime or dolomite (and organic matter) in the amount recommended by the laboratory. A pH of 8.5 is alkaline and is corrected by adding elemental sulphur, gypsum and plenty of organic matter.', null, '[{"point": "pH 5.0 is acidic: nutrients like phosphorus, calcium unavailable, aluminium toxic (1)", "marks": 1}, {"point": "Correct acidity with lime/ dolomite/ wood ash and compost (1)", "marks": 1}, {"point": "Correct alkalinity with sulphur/ gypsum/ organic matter (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns19', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS19b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS19b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS19b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS19b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Fertilisers for ornamental plants.

a) What do N, P and K in an NPK fertiliser do for a plant? (2 marks)', 'a) Nitrogen promotes leaf and stem growth and green colour, phosphorus encourages root development, flowering and seed setting, and potassium improves the quality of flowers and fruits, strengthens stems and increases resistance to disease and dry spells.', null, '[{"point": "N - leafy green growth (0.7)", "marks": 0.7}, {"point": "P - roots and flowering (0.6)", "marks": 0.6}, {"point": "K - flower and stem quality, disease and drought resistance (0.7)", "marks": 0.7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns20', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS20a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS20a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS20a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS20a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Fertilisers for ornamental plants.

b) A flower bed of 50 square metres needs 10 g of nitrogen per square metre. How much urea (46 % N) is required? (3 marks)', 'b) Total nitrogen = 50 x 10 = 500 g. Urea contains 46 percent N, so urea needed = 500 / 0.46 = 1087 g, about 1.1 kg, applied in two or three split doses rather than all at once.', null, '[{"point": "Total N = 50 x 10 = 500 g (1)", "marks": 1}, {"point": "Urea = 500/0.46 (2)", "marks": 1}, {"point": "= 1087 g, about 1.1 kg (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns20', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS20b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS20b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS20b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS20b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A Dzongkhag nursery must choose flowers and shrubs for different altitudes.

a) Why is altitude important when choosing ornamental plants for beautification? (2.5 marks)', 'a) Temperature falls as altitude rises, so higher places have more frost and a shorter growing season, while the lowlands are warm and humid. Each species is adapted to a range of conditions: subtropical ornamentals such as bougainvillea grow well in the warm south but are damaged by frost, whereas cool-climate plants such as primulas and many roses do better in the temperate zone.', null, '[{"point": "Temperature falls with altitude, frost and short growing season at high places (1.25)", "marks": 1.25}, {"point": "Plants have adapted ranges: subtropical plants fail in the cold, temperate ones struggle in the heat (1.25)", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns21', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS21a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS21a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS21a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS21a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A Dzongkhag nursery must choose flowers and shrubs for different altitudes.

b) Name three plants for the cool temperate zone and three for the warm subtropical zone. (2.5 marks)', 'b) Cool temperate: rhododendron, primula, magnolia, hydrangea, roses, pansy and ornamental cherry. Warm subtropical: bougainvillea, hibiscus, canna, frangipani, poinsettia and many tropical orchids. The final list should be tested locally because microclimates differ.', null, '[{"point": "Cool: rhododendron, primula, magnolia, hydrangea, rose, cherry, pansy etc. (any three) (1.25)", "marks": 1.25}, {"point": "Warm: bougainvillea, hibiscus, canna, frangipani (Plumeria), orchids, poinsettia etc. (any three) (1.25)", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns21', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS21b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS21b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS21b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS21b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Bhutan''s flora is an asset for beautification.

a) Name the national flower and the national tree of Bhutan and one place where they grow naturally or are widely seen. (2 marks)', 'a) The Himalayan blue poppy is the national flower; it grows in rocky alpine meadows at high altitude. The cypress (Himalayan cypress) is the national tree; it is common at mid altitudes and is often planted around dzongs and lhakhangs.', null, '[{"point": "National flower: Himalayan blue poppy (1)", "marks": 1}, {"point": "National tree: cypress (Himalayan cypress), often seen around dzongs/ lhakhangs and at mid altitudes; blue poppy grows in high alpine meadows (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: National symbols of Bhutan (Himalayan blue poppy = national flower; cypress = national tree) https://en.wikipedia.org/wiki/National_symbols_of_Bhutan and tourism pages (search summaries only; scientific names differ between sources so none is asked)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns22', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS22a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS22a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS22a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS22a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Bhutan''s flora is an asset for beautification.

b) Explain why native species should be used in public landscaping. (3 marks)', 'b) Native species are adapted to the local climate, soil and pests, so they survive with less water, fertiliser and care. They support local pollinators, birds and other wildlife and avoid the risk of introducing invasive plants, and they express the local identity and cultural character of the place while lowering the cost of maintenance.', null, '[{"point": "Adapted to climate/ soil, need less water, fertiliser and care (1)", "marks": 1}, {"point": "Support local insects, birds and biodiversity, avoid invasive species (1)", "marks": 1}, {"point": "Express national identity and culture, lower cost (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: National symbols of Bhutan (Himalayan blue poppy = national flower; cypress = national tree) https://en.wikipedia.org/wiki/National_symbols_of_Bhutan and tourism pages (search summaries only; scientific names differ between sources so none is asked)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns22', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS22b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS22b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS22b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS22b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Rhododendrons are an important group of ornamental plants.

a) Describe the habitat and soil needs of rhododendrons. (2.5 marks)', 'a) Rhododendrons prefer cool, humid places with filtered light, such as forest edges and slopes at mid and high altitudes. They need acid soil (about pH 4.5 to 6), rich in humus and well drained but moist, with a shallow root system that must not dry out, so they are mulched with leaf mould.', null, '[{"point": "Cool moist places, partial shade/ forest edge, high humidity (1.25)", "marks": 1.25}, {"point": "Acidic (pH 4.5-6), humus-rich, well-drained soil; shallow roots, mulch (1.25)", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns23', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS23a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS23a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS23a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS23a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Rhododendrons are an important group of ornamental plants.

b) Give two ways in which rhododendrons can be used in landscaping and two ways to propagate them. (2.5 marks)', 'b) They are used for spring flowering in shrub borders and woodland gardens, for informal screens and as background planting in parks at suitable altitudes. They are propagated from seed (slow, with variable plants), from semi-hardwood cuttings taken in summer, or by layering.', null, '[{"point": "Uses: spring colour in woodland/ shrub borders, screen/ background, large pots, along roads at suitable altitudes (1.25)", "marks": 1.25}, {"point": "Propagation: seed (slow), semi-hardwood cuttings in summer, layering (1.25)", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns23', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS23b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS23b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS23b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS23b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Invasive alien weeds spoil parks and roadsides.

a) Why are invasive plants a problem in landscaping? (2 marks)', 'a) Invasive plants grow and spread rapidly, crowd out the native and planted species, reduce biodiversity and change the habitat. They are costly to remove and some, such as Parthenium, cause allergies and others are poisonous to livestock.', null, '[{"point": "Spread fast, crowd out native plants and reduce biodiversity (1)", "marks": 1}, {"point": "Costly to control; some harm health/ livestock or block drains (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns24', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS24a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS24a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS24a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS24a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Invasive alien weeds spoil parks and roadsides.

b) Describe an integrated control programme for an invasive weed in a park. (3 marks)', 'b) Identify and map the infested areas, and remove the plants by hand with the roots before they set seed, using gloves where they cause allergy. Cover the cleared ground with mulch and plant a dense cover of desirable plants so that weeds cannot return; dispose of seed-bearing material by burning or deep burial rather than composting. Monitor and repeat the removal every season, inform the public, and never plant ornamental species known to be invasive.', null, '[{"point": "Identification and mapping; remove before seeding, whole plant with roots (1)", "marks": 1}, {"point": "Mulching, dense planting of desirable cover, mowing; careful disposal (burn/ bury not compost seeds) (1)", "marks": 1}, {"point": "Repeat monitoring; awareness; do not plant invasive ornamentals (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns24', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS24b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS24b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS24b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS24b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Roof and vertical gardens in towns.

a) State the benefits of green roofs and green walls. (2.5 marks)', 'a) A planted roof insulates the building, keeping it cooler in summer and warmer in winter, and so saves energy; it holds rainwater and slows runoff, filters dust, reduces noise, creates a place for plants, birds and insects, makes the town greener and protects the roof membrane from sun, so it lasts longer.', null, '[{"point": "Insulation: cooler buildings in summer/ lower energy use (0.75)", "marks": 0.75}, {"point": "Rainwater retention, reduced runoff, cleaner air, noise reduction (1)", "marks": 1}, {"point": "Beauty, space for food/ flowers, biodiversity, longer roof life (0.75)", "marks": 0.75}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns25', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS25a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS25a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS25a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS25a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Roof and vertical gardens in towns.

b) State four technical points that must be considered before building a roof garden. (2.5 marks)', 'b) An engineer must confirm that the roof can carry the added weight of wet soil, plants and people; a good waterproof membrane and a root barrier are required; a drainage layer and a light growing medium are placed above it; and irrigation, safe access, railings and wind protection for plants must be arranged.', null, '[{"point": "Load-bearing capacity of the roof structure (0.75)", "marks": 0.75}, {"point": "Waterproofing and root barrier (0.75)", "marks": 0.75}, {"point": "Drainage layer, light growing medium (0.5)", "marks": 0.5}, {"point": "Irrigation, access and safety railing, wind exposure (0.5)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns25', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS25b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS25b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS25b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS25b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A thromde park is maintained by a small team of gardeners.

a) Prepare a monthly maintenance schedule listing five regular operations. (3 marks)', 'a) Weekly or fortnightly: mow and edge the lawns; water the beds at the right times and mulch them; weed, deadhead flowers and prune lightly; check for pests and diseases; sweep the paths, clear the drains, empty the bins and check the benches, lights and play equipment for safety. Each month: feed the plants according to the plan and replace dead plants. A register records who did what.', null, '[{"point": "Mowing, edging of lawns (0.6)", "marks": 0.6}, {"point": "Watering and mulching as needed (0.6)", "marks": 0.6}, {"point": "Weeding, pruning and removal of dead flowers (0.6)", "marks": 0.6}, {"point": "Fertilising and pest/ disease checks (0.6)", "marks": 0.6}, {"point": "Cleaning of paths, drains, bins, benches and checking safety of equipment (0.6)", "marks": 0.6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns26', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS26a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS26a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS26a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS26a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A thromde park is maintained by a small team of gardeners.

b) How can volunteers and schools assist in the maintenance, and what safeguards are needed? (2 marks)', 'b) Schools, clubs, offices and businesses can adopt a flower bed or a section of the park, join planting days and clean-up campaigns, and sponsor plants. They need training and supervision by the staff, proper tools and gloves, simple instructions about what they may do, and recognition for their contribution.', null, '[{"point": "Adopt-a-bed/ planting and clean-up days, school clubs, community groups, sponsorship (1)", "marks": 1}, {"point": "Training, supervision, tools and safety equipment, clear tasks, recognition (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns26', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS26b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS26b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS26b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS26b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A neighbourhood wants a campaign to keep its streets clean and green.

a) List five elements of a community beautification campaign. (3 marks)', 'a) Raise awareness through community meetings, schools, religious institutions and the media; organise regular clean-up drives and teach waste segregation; encourage each household to plant and care for flowers or trees in front of its home; hold a competition with awards for the cleanest and greenest street; and work with the thromde or gewog, volunteers and businesses, with monitoring of progress.', null, '[{"point": "Awareness through meetings, schools, media (0.6)", "marks": 0.6}, {"point": "Clean-up drives and waste segregation (0.6)", "marks": 0.6}, {"point": "Planting of trees/ flowers by households (0.6)", "marks": 0.6}, {"point": "Competition and awards for the best street/ home (0.6)", "marks": 0.6}, {"point": "Partnership with local government, volunteers; monitoring (0.6)", "marks": 0.6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns27', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS27a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS27a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS27a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS27a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A neighbourhood wants a campaign to keep its streets clean and green.

b) State two difficulties such a campaign may face and how to overcome them. (2 marks)', 'b) Interest falls after the first event: keep a regular calendar of events, give small rewards and appoint local leaders. Funds and materials are limited: seek sponsors, use local materials and plants raised in the community nursery, and let the households contribute labour.', null, '[{"point": "Loss of interest after the first events: regular follow-up, rewards, leaders (1)", "marks": 1}, {"point": "Lack of funds/ materials/ space: partnerships, sponsors, local materials, composting (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns27', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS27b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS27b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS27b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS27b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Bhutan''s Constitution requires forest cover to be kept for all time.

a) State the constitutional provision on forest cover. (2 marks)', 'a) Article 5 of the Constitution of the Kingdom of Bhutan states that a minimum of sixty percent of Bhutan''s total land shall be maintained under forest cover for all time.', null, '[{"point": "Article 5: a minimum of 60 % of the total land of Bhutan shall be maintained under forest cover for all time (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Constitution of the Kingdom of Bhutan 2008, Article 5 (60 % forest cover for all time) https://lpr.adb.org/resource/constitution-kingdom-bhutan ; Ministry of Foreign Affairs, Bhutan at a glance: environment https://www.mfa.gov.bt/rbedelhi/bhutan-at-glance/environment/ (checked via search summaries only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns28', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS28a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS28a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS28a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS28a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Bhutan''s Constitution requires forest cover to be kept for all time.

b) Explain how urban greening by a Beautification Officer supports this national commitment. (3 marks)', 'b) Town parks, street trees and green belts add green cover where people live, so the national commitment is also felt in daily life. Native trees give shade, cool the microclimate, filter dust, protect slopes and stream banks from erosion and provide habitat for birds. Tree-planting campaigns with schools and communities build a culture of caring for nature, which supports the protection of forests in the countryside.', null, '[{"point": "Increases green cover in towns: street trees, parks, green belts; native species (1)", "marks": 1}, {"point": "Environmental benefits: cooler microclimate, cleaner air, soil and water protection, habitat (1)", "marks": 1}, {"point": "Awareness and culture of care for nature, tree-planting campaigns (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Source: Constitution of the Kingdom of Bhutan 2008, Article 5 (60 % forest cover for all time) https://lpr.adb.org/resource/constitution-kingdom-bhutan ; Ministry of Foreign Affairs, Bhutan at a glance: environment https://www.mfa.gov.bt/rbedelhi/bhutan-at-glance/environment/ (checked via search summaries only)"], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns28', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS28b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS28b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS28b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS28b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Gardens can support pollinators and wildlife.

a) What is a pollinator-friendly garden? (2 marks)', 'a) It is a garden that provides flowers rich in nectar and pollen in every season, together with shelter (hedges, logs, undisturbed corners) and a source of water, and avoids harmful pesticides so that bees, butterflies and other pollinators can live and feed.', null, '[{"point": "A garden with continuous flowers through seasons, nectar/ pollen sources, shelter and water (1)", "marks": 1}, {"point": "Little or no pesticide, native flowers (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns29', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS29a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS29a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS29a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS29a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Gardens can support pollinators and wildlife.

b) State three practices that help pollinators and the reason for each. (3 marks)', 'b) Plant a mix of simple, single-flowered native plants that bloom in different months, so there is always food; avoid spraying insecticides, or spray only in the evening when bees are not active; leave small patches of bare ground, dead stems and a shallow water dish with stones, which provide nesting sites and drinking water.', null, '[{"point": "Plant a variety of single-flowered native species with different bloom times - continuous food (1)", "marks": 1}, {"point": "Avoid or limit spraying, use spray in the evening - protect bees (1)", "marks": 1}, {"point": "Leave some bare soil, dead stems and water dish - nesting and drinking places (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns29', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS29b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS29b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS29b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS29b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Green waste from parks and pruning.

a) List four ways of managing the green waste of a park. (2.5 marks)', 'a) Compost soft waste such as leaves, grass and flowers; chip pruned branches for mulch; make leaf mould from fallen leaves; use the large wood for firewood or craft; and avoid open burning, which pollutes the air and wastes nutrients.', null, '[{"point": "Composting leaves and grass (0.75)", "marks": 0.75}, {"point": "Mulching with chipped branches (0.75)", "marks": 0.75}, {"point": "Leaf mould, vermicompost (0.5)", "marks": 0.5}, {"point": "Firewood/ craft uses of large wood; not burning in the open (0.5)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns30', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS30a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS30a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS30a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS30a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Green waste from parks and pruning.

b) State the advantages of mulching. (2.5 marks)', 'b) A layer of mulch reduces evaporation, so less watering is needed; suppresses weeds; keeps the soil temperature even and protects it from the impact of heavy rain; and, as it decays, adds organic matter and nutrients to the soil.', null, '[{"point": "Conserves soil moisture, reduces watering (1)", "marks": 1}, {"point": "Suppresses weeds, keeps the soil cool and prevents erosion (1)", "marks": 1}, {"point": "Adds organic matter as it decays (0.5)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns30', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS30b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS30b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS30b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS30b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Lighting and furniture in a public garden.

a) State four points to consider when choosing outdoor lighting for a park. (2.5 marks)', 'a) Lighting should make paths, steps and entrances safe and visible; it should be energy efficient (LED or solar); it should be shielded and directed downwards to avoid glare and light pollution for nearby homes and wildlife; and the fittings must be weatherproof, strong against vandalism and simple to maintain.', null, '[{"point": "Safety and visibility of paths, steps and entrances (0.75)", "marks": 0.75}, {"point": "Energy efficiency: LED, solar (0.75)", "marks": 0.75}, {"point": "Avoid glare and light pollution; protect wildlife and night sky (0.5)", "marks": 0.5}, {"point": "Weatherproof, vandal resistant, easy maintenance (0.5)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns31', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS31a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS31a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS31a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS31a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Lighting and furniture in a public garden.

b) Mention four items of street furniture and the design considerations for them. (2.5 marks)', 'b) Benches, litter bins, information signs, shelters and drinking-water points are typical. They should be made of durable, weather-resistant materials (local wood or stone where suitable), be comfortable and reachable for all users including children, the elderly and persons with disabilities, fit with the local architectural style and be placed where they are used but do not block movement.', null, '[{"point": "Benches, bins, signs, shelters, drinking water points (any four) (1.5)", "marks": 1.5}, {"point": "Durable local materials, comfortable and accessible for all including the elderly and disabled, harmonise with local architecture, good location (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns31', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS31b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS31b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS31b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS31b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Maintaining safety in a plant nursery.

a) List four safety measures for nursery workers when using pesticides and tools. (3 marks)', 'a) Wear gloves, a mask, boots and long clothes when spraying; read and follow the label (dose, waiting period), never mix chemicals carelessly or eat or smoke during work; store pesticides in a locked, labelled place away from children, food and water; keep cutting tools sharp, carry and store them safely; wash hands and have a first-aid kit available.', null, '[{"point": "Wear PPE: gloves, mask, boots, long clothes (0.75)", "marks": 0.75}, {"point": "Read the label, correct dose, do not mix or eat/ drink while spraying (0.75)", "marks": 0.75}, {"point": "Store chemicals locked, away from children and food (0.75)", "marks": 0.75}, {"point": "Sharp tools handled with care; wash hands/ first-aid kit (0.75)", "marks": 0.75}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns32', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS32a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS32a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS32a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS32a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Maintaining safety in a plant nursery.

b) Name two records that a nursery should keep. (2 marks)', 'b) A stock and sales register for plants, seeds, fertilisers and chemicals, and a work record showing sowing and propagation dates, sprays applied, plants produced and costs, which helps planning and shows the income of the nursery.', null, '[{"point": "Stock/ sales register of plants, seeds and inputs (1)", "marks": 1}, {"point": "Work and spray record, production plan and costs (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns32', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS32b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS32b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS32b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS32b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Colour in the garden.

a) Explain the terms complementary, analogous and monochromatic colour schemes with one planting example each. (3 marks)', 'a) A complementary scheme uses colours opposite each other on the colour wheel, such as purple and yellow (for example salvia with marigold), giving strong contrast. An analogous scheme uses neighbours on the wheel, such as yellow, orange and red (calendula, marigold and zinnia), giving harmony. A monochromatic scheme uses tints and shades of one colour, for example an all-white bed, which is calm and elegant.', null, '[{"point": "Complementary: opposite on colour wheel, e.g. purple and yellow, high contrast (1)", "marks": 1}, {"point": "Analogous: neighbours on the wheel, e.g. yellow, orange, red, harmonious (1)", "marks": 1}, {"point": "Monochromatic: shades of one colour, e.g. all white garden, restful (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns33', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS33a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS33a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS33a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS33a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Colour in the garden.

b) Where would you use white or pale flowers and where warm colours? (2 marks)', 'b) White and pale flowers show up at dusk and light up shady corners, so are suited to evening seating areas and calm spaces. Warm colours (red, orange, yellow) catch the eye and look closer, so they are used at entrances and focal points where liveliness is wanted.', null, '[{"point": "White/ pale: evening areas, shady places, to brighten and calm (1)", "marks": 1}, {"point": "Warm colours: near entrances/ focal points, make spaces look closer, lively (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns33', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS33b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS33b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS33b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS33b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Healing and accessible gardens.

a) What is a therapeutic (healing) garden and who benefits from it? (2 marks)', 'a) A therapeutic garden is a space designed to promote healing and well-being through contact with plants, fragrance, colour, sound of water, touch and quiet seating. Patients in hospitals, the elderly, children, persons with disabilities and anyone stressed benefit from it.', null, '[{"point": "Garden designed to improve physical and mental well-being through plants, sensory experience, quiet places (1)", "marks": 1}, {"point": "Users: patients, elderly, children, people with disabilities, stressed people (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns34', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS34a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS34a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS34a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS34a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Healing and accessible gardens.

b) State four design features that make a garden accessible to wheelchair users. (3 marks)', 'b) Paths should be wide (at least about 1.2 m), firm and non-slip; ramps with gentle slopes and handrails replace steps; raised beds at a reachable height and resting places along the route help; signs must be clear, the route free of obstacles, and parking and toilets accessible.', null, '[{"point": "Wide, firm, non-slip paths (at least about 1.2 m) (0.75)", "marks": 0.75}, {"point": "Gentle ramps instead of steps, handrails (0.75)", "marks": 0.75}, {"point": "Raised beds at reachable height, seating/ resting points (0.75)", "marks": 0.75}, {"point": "Clear signs, no obstacles, accessible toilets/ parking (0.75)", "marks": 0.75}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns34', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS34b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS34b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS34b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS34b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Seasonal planning of flower beds for a town centre.

a) Why should the planting in a public flower bed be planned by season? (2 marks)', 'a) Different plants flower in different seasons and must be sown at the right time. A seasonal plan gives continuous colour through the year, avoids bare beds between crops, and lets the nursery raise the right number of seedlings in time and organise labour.', null, '[{"point": "To have colour in every season; correct sowing/ planting time for each species (1)", "marks": 1}, {"point": "Avoid empty beds, plan labour and seedlings (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns35', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS35a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'NS35a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS35a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS35a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Seasonal planning of flower beds for a town centre.

b) Name three flowers for each of summer and winter for the mid hills (with one reason for each choice). (3 marks)', 'b) Summer: marigold, zinnia and cosmos tolerate warmth and rain and give abundant colour. Winter and early spring: pansy, calendula and snapdragon are cool-season flowers that keep blooming in light frost. Any suitable alternatives are accepted, as long as they fit the local altitude.', null, '[{"point": "Summer, e.g. marigold, zinnia, petunia, cosmos, salvia - heat and rain tolerance (1.5)", "marks": 1.5}, {"point": "Winter/ early spring, e.g. pansy, calendula, snapdragon, sweet pea, primula - cool-season tolerance (1.5)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns35', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS35b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS35b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'NS35b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS35b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The design of a small entrance garden for a government office.

a) List the design considerations for such a garden. (2.5 marks)', 'a) The design should give a welcoming, clear approach with a focal point, such as a specimen tree or sculpture, at the entrance; keep the layout simple with hardy native plants so maintenance is low; and be safe, with clear views and unobstructed access for all, including persons with disabilities, and not interfere with parking or fire access.', null, '[{"point": "Welcoming approach, clear entrance and circulation, focal point (1)", "marks": 1}, {"point": "Simple layout, low maintenance, native/ hardy plants (0.75)", "marks": 0.75}, {"point": "Safety: no hiding places or obstructed views; parking and accessibility (0.75)", "marks": 0.75}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns36', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS36a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS36a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS36a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS36a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The design of a small entrance garden for a government office.

b) Suggest a plant list of one tree, two shrubs, two seasonal flowers and one groundcover for a cool temperate location, with the role of each. (2.5 marks)', 'b) Tree: magnolia or ornamental cherry for spring blossom and shade. Shrubs: hydrangea and camellia for summer and winter-spring flowers and permanent structure. Seasonal flowers: pansy and calendula for colour that can be replaced twice a year. Groundcover: creeping thyme or dwarf juniper to cover soil, suppress weeds and reduce maintenance. Any suitable hardy species for the altitude are acceptable.', null, '[{"point": "Tree: e.g. magnolia/ ornamental cherry - shade/ spring bloom/ focal (0.5)", "marks": 0.5}, {"point": "Shrubs: e.g. hydrangea, camellia - structure, flowers (0.5)", "marks": 0.5}, {"point": "Seasonal flowers: e.g. pansy, calendula - colour (0.5)", "marks": 0.5}, {"point": "Groundcover: e.g. creeping thyme/ dwarf juniper - weed control (0.5)", "marks": 0.5}, {"point": "Roles properly explained and suit the climate (0.5)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-ns36', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NS36b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'NS36b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'NS36b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'NS36b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Beautifying the Entrance of a Town
The main entrance of a growing Dzongkhag town is a busy roundabout and a 400 m approach road. At present it has bare slopes, a few dying ornamental plants, scattered litter, uneven footpaths and large advertising boards. Visitors form their first impression of the town here. The Dzongkhag has a small budget and one Beautification Officer with a team of six gardeners.

1. What principles and elements of landscape design would you apply in redesigning the entrance of the town? (15 marks)', 'The design should have one clear theme that reflects the town and the Dzongkhag, for example local flowers, stone and traditional motifs, giving unity and harmony. Because the road is seen from a moving vehicle, plants and features must be bold and in large simple groups, in a proportion to the roundabout. At the centre of the roundabout a focal point such as a specimen tree, a bed in a bold pattern or a landmark feature gives emphasis; the beds are balanced around it. Rhythm is created by repeating the same tree or shrub at equal intervals along the approach road, and contrast in colour, form and leaf texture adds interest, with a plan of seasonal flowers so that colour continues all year.
Function and safety come first: low plants (below about 0.75 m) near the junction so drivers can see traffic and pedestrians, no thorny or breakable species in front of the footpath, proper drainage and safe crossings. With a small budget, hardy native or well-adapted plants, mulch and drip irrigation keep maintenance low.', null, '[{"point": "Unity, harmony and a clear theme (local identity, simple palette)", "marks": 3}, {"point": "Focal point and balance at the roundabout, scale suited to fast-moving viewers (bold masses, large simple groups)", "marks": 3}, {"point": "Colour, texture, form and seasonal interest; rhythm by repetition along the road", "marks": 3}, {"point": "Safety and function: sight lines for drivers, no obstruction, pedestrians, drainage", "marks": 3}, {"point": "Low maintenance, native and hardy plants, cost control", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-case1', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NC1Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Beautifying the Entrance of a Town
The main entrance of a growing Dzongkhag town is a busy roundabout and a 400 m approach road. At present it has bare slopes, a few dying ornamental plants, scattered litter, uneven footpaths and large advertising boards. Visitors form their first impression of the town here. The Dzongkhag has a small budget and one Beautification Officer with a team of six gardeners.

2. Prepare a plan for the work, covering the main stages, resources, a time schedule and the way you would involve the public and other agencies. (20 marks)', 'Stages. 1) Survey the site, draw the existing situation and prepare the design and cost estimate; show it to the Dzongkhag administration and other agencies for approval. 2) Clear the site of litter and dead plants and remove or relocate the most obtrusive advertising boards in agreement with the owners. 3) Repair the drains, level the slopes, prepare the soil with compost and set out the beds. 4) Do the hard work: footpath repair, kerbs, edging and retaining walls where the slope is steep. 5) Plant trees first, then shrubs and groundcover, then seasonal flowers; mulch each bed. 6) Install a drip or hose-point irrigation, and finally, finishing and signs.
Resources. Estimate the quantities of plants, soil, compost, stone and labour; use plants from the Dzongkhag''s own nursery to save money, and divide the work into phases (the roundabout first, then the road in two sections) so the budget is spent in steps.
Schedule. Prepare the design and approvals in the dry season and plant at the start of the rains or in spring when plants establish easily; one phase is expected to take three to six months, with a plan for maintenance.
Participation. Work with the thromde or town authority, the roads, water and electricity agencies (to coordinate cables and drains), shopkeepers and the school. Invite schools, youth clubs and businesses to adopt beds, sponsor plants and join the planting day, and use local media for awareness.', null, '[{"point": "Stages: survey and design, approval, clearing and litter removal, soil and drainage work, hard landscape (footpath, kerbs, edging), planting, irrigation, signboards control", "marks": 6}, {"point": "Resources: budget estimate, plants from the Dzongkhag nursery, labour, tools, water supply; phasing to match the budget", "marks": 5}, {"point": "Time schedule: planting at the right season (spring/ start of rains), phases of 3-6 months", "marks": 4}, {"point": "Involvement: thromde/ municipality, roads and electricity agencies, schools, shops, volunteers and sponsors, awareness campaign", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-case1', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NC1Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Beautifying the Entrance of a Town
The main entrance of a growing Dzongkhag town is a busy roundabout and a 400 m approach road. At present it has bare slopes, a few dying ornamental plants, scattered litter, uneven footpaths and large advertising boards. Visitors form their first impression of the town here. The Dzongkhag has a small budget and one Beautification Officer with a team of six gardeners.

3. After the work is complete, how will you maintain the entrance and prevent it from deteriorating? (15 marks)', 'Prepare a written maintenance calendar: regular watering in the dry months, weeding and mulching, pruning of shrubs and hedges, deadheading flowers, mowing, feeding twice a year, replacing dead plants from the nursery each season and cleaning litter and drains every week. Name the gardeners responsible for each section and keep an annual budget for plants, water, tools and transport.
Reduce damage by working with the community: businesses and schools adopt a bed, signs ask people not to dump waste or walk on beds, and the town rules on advertising and littering are enforced. Awareness through the media and the school clubs builds pride.
Monitor the area with a simple monthly inspection checklist and photographs, record failures, and use the lessons to change the plants and the schedule, introducing new seasonal displays to keep the area interesting.', null, '[{"point": "Maintenance schedule: watering, weeding, pruning, replacing plants, fertilising, mowing, litter", "marks": 5}, {"point": "Responsibilities and budget: named staff, annual budget, tools and water", "marks": 4}, {"point": "Community: adopt-a-bed, penalties/ rules on dumping and advertising, awareness", "marks": 3}, {"point": "Monitoring and improvement: inspection checklist, photographs, replacing failures, seasonal changes", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-case1', 3, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NC1Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: A Neglected Riverside Park
A thromde owns a 1.2-hectare riverside strip that was once a popular park. It now has overgrown weeds, a damaged footpath, broken benches, bare soil that erodes during the monsoon, and waste dumped by the river. Residents want it restored as a safe family space, but the thromde has limited funds and wishes the community to share responsibility.

1. Identify the main problems of the park and the principles you would follow in its restoration. (15 marks)', 'The problems are soil erosion on the bank during the monsoon, poor drainage and a damaged footpath, overgrown weeds and dumped waste, broken seating, probably poor lighting, and no regular maintenance or ownership.
The restoration should follow these principles: (1) safety and accessibility - safe paths, railings near the water and ramps for the elderly, children and people with disabilities; (2) nature-based protection - stabilise the bank with deep-rooted native grasses, shrubs and trees (and stone walls or gabions only where needed), and leave a vegetated buffer along the river that filters runoff; (3) native, hardy and low-maintenance planting; (4) community participation, because people who help to plan a park look after it; and (5) cost-effectiveness, using phased work and local materials.', null, '[{"point": "Problems: erosion, drainage, weeds, litter, broken furniture, unsafe/ no lighting, no maintenance", "marks": 5}, {"point": "Principles: safety, accessibility for all, nature-based protection of the river bank, native species, low maintenance", "marks": 5}, {"point": "Participation and ownership: involve users in planning; clear management", "marks": 3}, {"point": "Cost-effectiveness and phasing", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-case2', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NC2Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: A Neglected Riverside Park
A thromde owns a 1.2-hectare riverside strip that was once a popular park. It now has overgrown weeds, a damaged footpath, broken benches, bare soil that erodes during the monsoon, and waste dumped by the river. Residents want it restored as a safe family space, but the thromde has limited funds and wishes the community to share responsibility.

2. Prepare a concept design for the park: zones, planting, structures and facilities, with reasons. (20 marks)', 'Zones. An attractive entrance with flower beds and an information board; a children''s play area close to the entrance where it can be watched; picnic and seating areas under shade trees; a quiet corner for older people and reflection; a walking loop of about 600 m along the river; and an undisturbed vegetated buffer next to the water.
Planting. Large shade trees (selected for the local altitude) near the seating, bank-stabilising grasses, bamboo or willows, and shrubs along the water edge for their roots; colourful seasonal and perennial flowers at the entrance; all species should be native or well adapted, and no invasive plants.
Structures. A path of compacted gravel or stone with edging (permeable to rainwater), stone or gabion walls on the steepest eroded parts, benches, waste bins with a collection system, solar LED lights, a small toilet block and clear signs, including those that discourage dumping.
Water management. Grassed swales and a rain garden collect and slow the rainwater before it reaches the river, preventing erosion and pollution; a safe viewing platform with railings gives access to the river without damaging the bank.', null, '[{"point": "Zoning: entrance, play area, seating/ picnic, quiet/ contemplation, walking loop, river buffer", "marks": 5}, {"point": "Planting: trees for shade, bank-stabilising grasses/ shrubs, flowers at the entrance, native species", "marks": 5}, {"point": "Structures: path of permeable material, retaining/ gabion, seating, bins, lights, toilets and signs", "marks": 5}, {"point": "Drainage and water: swales, rain gardens, safe viewing point, no pollution to the river", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-case2', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NC2Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: A Neglected Riverside Park
A thromde owns a 1.2-hectare riverside strip that was once a popular park. It now has overgrown weeds, a damaged footpath, broken benches, bare soil that erodes during the monsoon, and waste dumped by the river. Residents want it restored as a safe family space, but the thromde has limited funds and wishes the community to share responsibility.

3. Explain how the thromde can organise the management of the park together with the community after the restoration. (15 marks)', 'Form a park committee with residents, school representatives, shopkeepers and the thromde staff, which draws up a simple management plan and rules (no dumping, no damage to plants, clean-up of pet waste). Gardeners of the thromde do the technical work such as pruning, irrigation and repair, while volunteers join monthly clean-up and planting days, and schools adopt sections of the park.
To raise money, the committee can organise small events and markets, collect a modest fee for events, find business sponsors in return for recognition on the signboards, and supplement the thromde''s annual budget. Regular inspections, a complaint box or hotline, a notice board with the activities and yearly review meetings keep everyone informed and the park in good condition.', null, '[{"point": "Park committee/ friends of the park with residents, schools and businesses; roles", "marks": 4}, {"point": "Maintenance duties, volunteer days, user rules and enforcement", "marks": 4}, {"point": "Funds: small fees/ events, sponsorship, thromde budget", "marks": 4}, {"point": "Monitoring and communication", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-case2', 3, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NC2Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case III: Greening a School Campus
A higher secondary school with 900 students has a barren campus: bare earth in the front yard, a few neglected flower pots, a steep slope behind the hostel where soil washes down after the rains, and no garden activities. The principal wants the campus to be green and clean and also to give students practical learning about plants. The school has a small plot beside the kitchen, a tap with limited water and a Scouts/ Eco Club.

1. Propose a landscape plan for the campus that includes the front yard, the slope and the learning areas. (15 marks)', 'Front yard: plant shade trees at the edges and a flower bed with seasonal flowers at the gate, keep a lawn or open space for assembly and sports, and add a few labelled specimen trees. Avoid thorny or poisonous plants where students play.
The slope behind the hostel: stop the erosion by shaping simple terraces with low stone or bamboo retaining walls, planting deep-rooted grasses, shrubs and trees on the slope, and cutting a stone-lined drain along the top and bottom to carry rainwater safely.
Learning areas: set up a small school nursery for raising seedlings, a kitchen garden or herb bed on the plot near the kitchen (vegetables for the school meal), a compost pit for kitchen and garden waste, an outdoor classroom with seats under trees and name tags with the common and scientific names of the plants. Paths connect all areas, and plants are chosen to be safe, hardy and suited to the climate.', null, '[{"point": "Front yard: welcoming entrance planting, lawn/ assembly area, shade trees, flower beds with school colours", "marks": 4}, {"point": "Slope: stabilise with terraces/ retaining walls, grass, shrubs, trees; drainage channels", "marks": 4}, {"point": "Learning areas: nursery, vegetable/ herb garden, composting, labelled plants, outdoor classroom, sitting areas", "marks": 5}, {"point": "Selection of suitable, safe plants; pathway and safety for students", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-case3', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NC3Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC3Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC3Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case III: Greening a School Campus
A higher secondary school with 900 students has a barren campus: bare earth in the front yard, a few neglected flower pots, a steep slope behind the hostel where soil washes down after the rains, and no garden activities. The principal wants the campus to be green and clean and also to give students practical learning about plants. The school has a small plot beside the kitchen, a tap with limited water and a Scouts/ Eco Club.

2. Describe how the school can run a nursery and garden as a learning programme, with the responsibilities of students and teachers, and how it can manage water for it. (20 marks)', 'Organisation. The Eco Club coordinates the programme, a teacher is in charge, and each class or house is responsible for a bed or part of the nursery according to a weekly rota. The Dzongkhag''s agriculture and beautification staff provide training and some seeds and seedlings.
Activities. Students sow seeds, take cuttings, pot seedlings, transplant, weed, compost and record dates, growth and costs in a notebook, which links to the science, agriculture and mathematics lessons. Seedlings are used in the school''s own beds or exchanged with other institutions.
Water. Collect rainwater from roofs in tanks, and use it in the dry season; mulch beds, water in the early morning or evening with a can or a simple drip line, and re-use water from washing vegetables. Group plants with similar water needs.
Safety and sustainability. Teach the safe use of tools, keep chemicals out of the programme (use compost and neem-type natural controls), arrange the care of the plants in holidays through a duty roster, and use the produce for the school meals and the sale of seedlings to fund the next season''s inputs.', null, '[{"point": "Organisation: Eco Club/ houses/ classes assigned to beds with a rota; teacher in charge; training by the Beautification/ Agriculture staff", "marks": 5}, {"point": "Activities: seed sowing, cuttings, potting, transplanting, composting, records; link to Science and Agriculture lessons", "marks": 5}, {"point": "Water management: rainwater harvesting from roofs, mulching, drip/ watering can at the right time, reuse of kitchen water", "marks": 5}, {"point": "Safety and sustainability: tool and chemical safety, holiday care, using products (seedlings, vegetables) for the school", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-case3', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NC3Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC3Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC3Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC3Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case III: Greening a School Campus
A higher secondary school with 900 students has a barren campus: bare earth in the front yard, a few neglected flower pots, a steep slope behind the hostel where soil washes down after the rains, and no garden activities. The principal wants the campus to be green and clean and also to give students practical learning about plants. The school has a small plot beside the kitchen, a tap with limited water and a Scouts/ Eco Club.

3. What benefits will the campus greening bring to students, the school and the community, and how will you measure the success of the project? (15 marks)', 'Students learn practical skills in gardening, plant science and teamwork, spend time outdoors, eat fresh food and take responsibility and pride in their school. The campus becomes cooler, cleaner and more attractive, the slope is protected, kitchen and garden waste is converted to compost, and some food and a little income are produced. Families and neighbouring schools learn from the example and receive seedlings.
Success is measured by indicators: the number and survival percentage of trees and shrubs planted, the area greened, the amount of waste composted, kilograms of vegetables harvested, the number of students taking part, litres of rainwater stored, and the observed reduction in erosion. The Eco Club reviews the indicators every term, reports to the principal and parents'' meeting, and the best-kept beds are given awards.', null, '[{"point": "Benefits to students: skills, health, learning, well-being, pride, responsibility", "marks": 4}, {"point": "School/ community: cleaner and cooler campus, erosion control, food, income, example for households", "marks": 4}, {"point": "Indicators: number of plants surviving, area greened, waste composted, student participation, produce, water saved", "marks": 4}, {"point": "Review and recognition: yearly review, competition, reporting", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-case3', 3, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NC3Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC3Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC3Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC3Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case IV: Landscaping around a Heritage Site
A dzong in a Dzongkhag centre attracts many local pilgrims and tourists. The area around it has a car park on bare gravel, ornamental plants of mixed quality, and an unplanned bazaar. The Dzongkhag wants a landscape plan for the approach and surroundings that respects the sacred and historic character of the dzong, handles the crowds during the annual tshechu, and is easy to maintain.

1. What special considerations should guide landscaping around a dzong or other heritage and religious site? (15 marks)', 'The landscape must respect the sacred and historic character of the dzong. This means keeping the main view of the building open, not placing tall plants or structures that hide it, using calm and simple design instead of bright decorations, and consulting the monastic body, the heritage authorities and the community before work. Materials such as local stone, slate and timber and plants from the local flora blend with the architecture and traditional character.
Function also matters: wide, even and safe paths and steps for pilgrims and visitors, ramps for the elderly, benches in shade, adequate lighting and clear signs, and open space for the tshechu crowd. Technical care is needed around the structure: deep-rooting trees must be kept away from foundations and walls, rainwater has to be led away from the walls, and heavy machinery and parking should not damage the old structures.', null, '[{"point": "Respect: do not obstruct views of the building, keep sacred character, avoid loud/ modern clutter, consult religious and heritage authorities", "marks": 5}, {"point": "Design: traditional materials (stone, wood), local plants, simple forms, harmonise with architecture", "marks": 4}, {"point": "Function: crowd flow, accessibility, seating, safe paths, lighting, signs", "marks": 3}, {"point": "Care for the setting: protect trees and foundations, drainage, avoid deep roots near walls", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-case4', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NC4Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC4Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC4Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC4Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case IV: Landscaping around a Heritage Site
A dzong in a Dzongkhag centre attracts many local pilgrims and tourists. The area around it has a car park on bare gravel, ornamental plants of mixed quality, and an unplanned bazaar. The Dzongkhag wants a landscape plan for the approach and surroundings that respects the sacred and historic character of the dzong, handles the crowds during the annual tshechu, and is easy to maintain.

2. Prepare a plan for the approach, the car park and the bazaar edge, including planting, circulation and management of the festival crowd. (20 marks)', 'Approach. Create a clear ceremonial approach with a stone-paved path lined by trees that suit the setting (for example cypress or other native species used traditionally), underplanted with simple perennial and seasonal flowers in a calm colour scheme; clear signs explain the history and etiquette in local languages and English.
Car park. Replace bare gravel with permeable paving or grass-pave so that rainwater infiltrates, mark bays for cars and buses, provide a drop-off point for the elderly, and plant shade trees and hedges around the edge so that the cars are screened from the dzong''s view.
Bazaar edge. Relocate the stalls into a planned row with simple traditional-style shelters, provide waste bins, water points and sanitation, and use shrubs or a low wall to screen the back of stalls.
Festival crowds. Prepare a crowd plan with the dzong administration, police and health staff: marked entry and exit routes, temporary barriers that can be stored, enough toilets, lights, first-aid and fire access lanes, and a clear way for the emergency vehicle. After the festival the beds and paths are checked and repaired.', null, '[{"point": "Approach: avenue of native/ culturally suitable trees, stone-paved path, flower beds in restrained palette, signs", "marks": 5}, {"point": "Car park: permeable paving, trees for shade, edge planting, clear marking, separate bus/ car/ drop-off", "marks": 5}, {"point": "Bazaar edge: planned stalls, waste bins, screen planting, hygiene and water", "marks": 5}, {"point": "Festival crowds: temporary barriers, marked routes, first aid, toilets, lighting, fire access, plan with police/ dzong administration", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-case4', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NC4Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC4Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC4Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC4Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case IV: Landscaping around a Heritage Site
A dzong in a Dzongkhag centre attracts many local pilgrims and tourists. The area around it has a car park on bare gravel, ornamental plants of mixed quality, and an unplanned bazaar. The Dzongkhag wants a landscape plan for the approach and surroundings that respects the sacred and historic character of the dzong, handles the crowds during the annual tshechu, and is easy to maintain.

3. Explain how you would manage the environmental and cultural sustainability of the project, including waste and the behaviour of tourists. (15 marks)', 'Provide waste bins at suitable places with separate containers for wet and dry waste, collect them every day in the tourist season, compost the garden and market organic waste and discourage plastic use by supporting reusable water bottles and cloth bags. Fines for littering and a regular cleaning team keep the area tidy.
Visitors are guided by clear signs on how to behave at a religious place (dress, no loud noise, photography rules, not climbing on walls), trained guides and volunteers explain the customs, and at the peak festival times the entry may be managed in groups.
Environmentally, use native plants and organic methods near the springs and streams, avoid over-lighting, conserve water with mulches and drip lines, and protect old trees. For local benefit, give local women and youth the opportunity to run nurseries, sell plants and crafts, and to take part in maintenance, and collect feedback from visitors and residents every year to improve the plan.', null, '[{"point": "Waste management: segregation bins, regular collection, composting of garden waste, ban on plastic/ littering", "marks": 5}, {"point": "Visitor management: signs on conduct, guides, limits at peak times, dress and photography etiquette", "marks": 4}, {"point": "Environment: water use, native planting, no pesticides near the water sources, lighting design", "marks": 3}, {"point": "Local benefit and monitoring: local crafts/ plant sales, community role, feedback", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-case4', 3, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NC4Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC4Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC4Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC4Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case V: A Flower Growers'' Cooperative
Fifteen farm households in a Dzongkhag want to produce cut flowers and potted plants for hotels, offices, weddings and festivals in the nearest town. At present most flowers sold in the town are brought from outside. The group has about 0.5 acre of land with a stream, a small amount of savings and a loan offer, but little experience of marketing or protected cultivation.

1. Advise the group on the choice of crops and production system, with reasons. (15 marks)', 'First survey the market: ask the hotels, offices, florists and event organisers which flowers and colours they buy and when (for example weddings and festival seasons). Select crops that suit the local altitude and climate and have steady demand, such as gladiolus, chrysanthemum, carnation, lilies and roses, with a few potted plants and foliage for decoration, and choose a mixture of fast crops (marigold, gladiolus) for early income and slower high-value crops (rose, gerbera, orchids) for later.
Use open beds for seasonal flowers and bulbs and a small polyhouse for high-value cut flowers, which gives better quality, protection from the weather and a longer harvesting period. Install drip irrigation using stream water with a tank and filter, test the soil, improve it with compost and obtain disease-free planting material from a reliable nursery.
Start with a small area, learn and expand gradually, and spread the risk across several crops and the production calendar.', null, '[{"point": "Crop choice: based on market demand and climate (e.g. gladiolus, chrysanthemum, carnation, gerbera, rose, lilies, orchids, potted plants), a mix of fast and slow crops", "marks": 5}, {"point": "Production system: polyhouse for high-value cut flowers, open beds for seasonal flowers/ bulbs; drip irrigation; good planting material", "marks": 5}, {"point": "Land and water: site preparation, soil test, compost, stream water management", "marks": 3}, {"point": "Start small and expand; risk spreading", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-case5', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NC5Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC5Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC5Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC5Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case V: A Flower Growers'' Cooperative
Fifteen farm households in a Dzongkhag want to produce cut flowers and potted plants for hotels, offices, weddings and festivals in the nearest town. At present most flowers sold in the town are brought from outside. The group has about 0.5 acre of land with a stream, a small amount of savings and a loan offer, but little experience of marketing or protected cultivation.

2. Prepare a plan for harvest, post-harvest handling, quality control and marketing. (20 marks)', 'Harvest flowers at the correct stage in the cool early morning with sharp clean tools and put the stems in clean water at once. In the grading shed sort stems by length, straightness and freshness, make uniform bunches (for example 10 or 20 stems) and label each bunch with the grade.
Post-harvest handling. Condition the stems in water with a preservative solution, hold them in a cool shaded room or a small cold room, then pack them in sleeves or boxes and move them to town in the cool of the morning in a covered vehicle so they do not wilt.
Marketing. Make written supply agreements with hotels, offices and florists with fixed days and quantities, set prices based on the costs plus a fair margin and compared with the imported flowers, and develop a name and logo for the group''s products. Use festival and wedding seasons for special orders, social media and phone messaging for offers, and a common sales counter in the town.
Quality and records. Use common grading standards for all members, keep records of production, sales and costs, collect feedback from buyers and discuss it at the group''s monthly meeting.', null, '[{"point": "Harvest and grading: stage, time of day, sharp tools, bunching standard stems, quality grades", "marks": 5}, {"point": "Post-harvest: water immediately, cooling, preservative, cold storage or shade, packaging and transport care", "marks": 5}, {"point": "Marketing: market survey, contracts with hotels/ florists, price setting, branding, local events and online contact, supply schedule", "marks": 6}, {"point": "Quality and records: standards, records of sales, feedback, joint sales point", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-case5', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NC5Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC5Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC5Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC5Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case V: A Flower Growers'' Cooperative
Fifteen farm households in a Dzongkhag want to produce cut flowers and potted plants for hotels, offices, weddings and festivals in the nearest town. At present most flowers sold in the town are brought from outside. The group has about 0.5 acre of land with a stream, a small amount of savings and a loan offer, but little experience of marketing or protected cultivation.

3. Discuss how the cooperative can be organised and the risks it should plan for, with ways of reducing them. (15 marks)', 'Organisation. The households form a registered group with an elected committee, written rules, and clear roles for production, marketing and accounts. Shared assets such as the polyhouse, cold room and transport are managed jointly, work is rostered, and profits are shared in a transparent way according to the labour or the quantity supplied.
Finance. Prepare a budget with the cost of the structure, planting material, inputs and labour, plan the loan repayment from expected sales, and keep a reserve fund from every sale for emergencies. Accounts are kept in a book and read at meetings.
Risks and responses. Bad weather and diseases are reduced with protected cultivation, correct spacing and IPM; price fluctuations by selling on contract and growing several crops; delays in transport by agreed delivery times and good packing; conflict inside the group by clear rules and open meetings; and the loss of a main buyer by having several outlets.
Support. Ask the Dzongkhag agriculture and beautification staff for training and technical help, and link the group with research centres and other growers to learn about new varieties and methods.', null, '[{"point": "Organisation: elected committee, rules, roles (production, marketing, accounts), shared tools/ greenhouse, profit sharing", "marks": 5}, {"point": "Finance: budget, loan repayment plan, savings fund, record-keeping", "marks": 3}, {"point": "Risks: weather and pests, price fluctuation, transport delays, disputes, market loss; ways: protected cultivation, IPM, diversification, insurance/ reserve, contracts", "marks": 5}, {"point": "Support: training and technical help from agencies, linkage with research/ extension", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-case5', 3, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NC5Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC5Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC5Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC5Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case VI: Green Infrastructure for a Valley Town
A rapidly growing valley town in the mid-hills faces hot summer afternoons in the dense centre, flash flooding in the main road after heavy monsoon rain, erosion on the slopes above the town and a stream choked with waste. Planners wish to use green infrastructure to deal with these problems while making the town more attractive.

1. Explain what green infrastructure is and how it can address the heat, flooding and erosion problems of the town. (15 marks)', 'Green infrastructure is a planned network of natural and semi-natural elements - trees, parks, green roofs and walls, rain gardens, swales, wetlands, stream buffers and green corridors - that provides environmental, social and economic benefits, such as cooling, water management and recreation.
Heat: trees and parks give shade and cool the air by evaporation and transpiration; green roofs and walls reduce heat entering buildings; pale, permeable surfaces absorb less heat than dark asphalt.
Flooding: rain gardens, swales and permeable paving let rainwater soak into the ground instead of rushing over hard surfaces; small retention ponds and a vegetated stream buffer slow and store the water, reducing the peak flow in the road.
Erosion: terraces and slopes planted with deep-rooted grasses, shrubs and trees hold the soil, and drains with stone-lined channels carry the water safely. The elements also bring beauty, shade, habitat and places for people to meet.', null, '[{"point": "Definition: planned network of trees, parks, green roofs, swales, wetlands and corridors that delivers environmental and social benefits", "marks": 3}, {"point": "Heat: street trees, green roofs, parks, light-coloured surfaces; shade and evapotranspiration", "marks": 4}, {"point": "Flooding: rain gardens, swales, permeable paving, retention, restored stream buffer to slow and absorb runoff", "marks": 4}, {"point": "Erosion: vegetated terraces, deep-rooted species, afforestation, drains", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-case6', 1, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NC6Q1', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC6Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC6Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC6Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case VI: Green Infrastructure for a Valley Town
A rapidly growing valley town in the mid-hills faces hot summer afternoons in the dense centre, flash flooding in the main road after heavy monsoon rain, erosion on the slopes above the town and a stream choked with waste. Planners wish to use green infrastructure to deal with these problems while making the town more attractive.

2. Prepare an action plan that specifies the measures for the town centre, the main road, the slopes and the stream, with the species and design details you would use. (20 marks)', 'Town centre. Plant shade trees with wide planting pits and tree grates along the streets, make pocket parks on small vacant plots, encourage green roofs and balcony planting for new buildings, and provide shaded seating for pedestrians.
Main road. Replace part of the paved footpath with permeable paving; build planted bioswales and rain gardens along the edges to receive runoff from the road; clean and enlarge the drains and the gully inlets before each monsoon.
Slopes. Shape terraces with low retaining walls; plant vetiver or other deep-rooted native grasses along the contour lines, with shrubs and trees above; build stone-lined drains at the top of the slope to divert runoff, and forbid cutting vegetation or dumping soil on the slope.
Stream. Organise a clean-up, place waste bins and rules to prevent dumping, and restore a buffer strip of native riverbank plants (grasses, shrubs, willows and bamboo, as locally suitable) which stabilises the banks, filters the runoff and gives habitat.', null, '[{"point": "Town centre: street trees with wide pits, small parks/ pocket parks, green roofs, shaded seating", "marks": 5}, {"point": "Main road: permeable footpaths, bioswales/ rain gardens along the road, adequate drains and gully cleaning", "marks": 5}, {"point": "Slopes: terracing, vetiver/ native grasses, shrubs and trees, check drains, no cutting without protection", "marks": 5}, {"point": "Stream: clean-up, buffer of native riparian plants, no dumping, waste bins and community monitoring", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-case6', 2, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NC6Q2', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'NC6Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'NC6Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'NC6Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case VI: Green Infrastructure for a Valley Town
A rapidly growing valley town in the mid-hills faces hot summer afternoons in the dense centre, flash flooding in the main road after heavy monsoon rain, erosion on the slopes above the town and a stream choked with waste. Planners wish to use green infrastructure to deal with these problems while making the town more attractive.

3. How would you finance, implement and monitor the plan, and ensure the public takes part? (15 marks)', 'Finance: combine the thromde''s annual budget with project funds from national agencies and development partners that support green and climate programmes, and sponsorship from businesses; work in priority phases (the flood-prone road and the eroding slope first). Implementation: assign the thromde as coordinator with the roads, water, forest and agriculture agencies, include requirements for green space, permeable surfaces and roof planting in the building rules, and train the gardeners and engineers in the new techniques.
Participation: awareness campaigns, tree-planting days with schools and offices, adopt-a-tree and adopt-a-bed schemes, a system for citizens to report blocked drains and dumping, and recognition for neighbourhoods that take part.
Monitoring: track the number of trees planted and surviving, the area of green space, the flooding events and slope failures after each monsoon, temperature or air-quality readings in the centre and the water quality of the stream; publish an annual report and adjust the plan accordingly.', null, '[{"point": "Funding: municipal budget, national/ international green funds, private sponsors, user contributions; phased by priority", "marks": 4}, {"point": "Implementation: roles of thromde, agencies, contractors; standards in building rules for green space; training of staff", "marks": 4}, {"point": "Public participation: awareness, volunteers, schools, adopt-a-tree, complaints/ feedback", "marks": 4}, {"point": "Monitoring: indicators (trees planted/ surviving, temperature, flood events, slope failures, stream quality), annual report", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'beautification-officer'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Beautification Officer): new questions, batch 2", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-beautnew2-case6', 3, null, null, (select id from public.specialisations where code = 'beautification-officer'), null)
  returning id
)
insert into me_q select 'NC6Q3', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'NC6Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'NC6Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'NC6Q3';
commit;

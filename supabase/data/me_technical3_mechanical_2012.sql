-- ME Paper III (Technical, Mechanical Engineering): BCSE 2012, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'mechanical-engineering', 'Mechanical Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'mechanical-engineering') is null then raise exception 'unknown specialisation mechanical-engineering'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Hooke''s law holds good up to', null, 'Stress is proportional to strain up to the limit of proportionality, which for most metals practically coincides with the elastic limit - the textbook answer among these options.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Elastic limit', true, 1), ('B', 'Plastic limit', false, 2), ('C', 'Yield point', false, 3), ('D', 'Breaking point', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to Indian standard specification, 100 H6/g5 refers to', null, 'In 100 H6/g5, 100 mm is the basic size, the capital letter H6 is the hole (fundamental deviation H, IT grade 6) and the small letter g5 is the shaft (deviation g, IT grade 5).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tolerance grade of 6 for the shaft and 5 for the hole', false, 1), ('B', 'Tolerance grade of 6 for the hole and 5 for the shaft', true, 2), ('C', 'Tolerance grade of 11 for the shaft', false, 3), ('D', 'Tolerance grade of 11 for the hole', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In case of a multiple disc clutch, if n1 is the number of discs on the driving shaft and n2 is the number of discs on the driven shaft, the number of pairs of contact surfaces will be', null, 'With n1 driving and n2 driven discs placed alternately, the number of pairs of contact surfaces is n = n1 + n2 − 1.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'n1 + n2 − 1', true, 1), ('B', 'n1 + n2 + 1', false, 2), ('C', 'n1 + n2', false, 3), ('D', 'n1 − n2', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A brake commonly used in motor cars is', null, 'Internal expanding (drum) shoe brakes are the brakes commonly used in motor cars and light trucks (textbook answer; many modern cars also use disc brakes).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Internal expanding brake', true, 1), ('B', 'Shoe brake', false, 2), ('C', 'Band brake', false, 3), ('D', 'Band and block brake', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The size of the gear is usually specified by', null, 'A gear''s size is specified by its pitch circle diameter (with module or diametral pitch and number of teeth).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pressure angle', false, 1), ('B', 'Pitch circle diameter', true, 2), ('C', 'Tooth thickness', false, 3), ('D', 'Circular pitch', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Steel containing up to 0.15% carbon is known as', null, 'Plain carbon steels: dead mild steel up to 0.15% C, low carbon (mild) steel 0.15-0.45% C, medium carbon 0.45-0.8% C, high carbon 0.8-1.5% C.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'High carbon steel', false, 1), ('B', 'Medium carbon steel', false, 2), ('C', 'Dead mild steel', true, 3), ('D', 'Mild steel', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Steel widely used for motor car crankshaft is', null, 'Nickel-chrome (nickel-chromium) steel combines strength, toughness and hardenability and is widely used for motor car crankshafts, axles and gears.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Silicon steel', false, 1), ('B', 'Nickel-chrome steel', true, 2), ('C', 'Nickel steel', false, 3), ('D', 'Chrome steel', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The maximum bending stress in a curved beam having symmetrical section always occurs at the', null, 'In a curved beam the neutral axis shifts towards the centre of curvature and the stress distribution is hyperbolic, so the maximum bending stress occurs at the inside fibre.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Centroidal axis', false, 1), ('B', 'Neutral axis', false, 2), ('C', 'Outside fibre', false, 3), ('D', 'Inside fibre', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following joints is commonly used for pipes carrying water at low pressure?', null, 'A socket or coupler joint (threaded pipe ends screwed into a socket) is the common joint for small pipes carrying water at low pressure.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Spigot and socket joint', false, 1), ('B', 'Union joint', false, 2), ('C', 'Socket or a coupler joint', true, 3), ('D', 'Nipple joint', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A key made from a cylindrical disc having segmental cross-section is known as', null, 'A Woodruff key is cut from a cylindrical disc and has a segmental (half-moon) cross-section; it can tilt in its recess to align itself, useful on tapered shafts.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Woodruff key', true, 1), ('B', 'Feather key', false, 2), ('C', 'Tangential key', false, 3), ('D', 'Flat saddle key', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the oxy-acetylene welding process, a reducing flame is produced when', null, 'A reducing (carburising) flame has excess acetylene: it is obtained by reducing the oxygen supply below that needed for the neutral flame.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The supply of acetylene to the neutral flame is decreased', false, 1), ('B', 'The supply of oxygen to the neutral flame is increased', false, 2), ('C', 'Equal volumes of oxygen and acetylene are mixed in the welding torch and burnt at the torch tip', false, 3), ('D', 'The supply of oxygen to the neutral flame is decreased', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What are the different types of turbines used in hydropower plants? Give two characteristic factors used for the selection of turbine.', 'Types of hydraulic turbines used in hydropower plants:
1. Impulse turbines - all the available head is converted into kinetic energy in nozzles, and free jets strike the buckets at atmospheric pressure: Pelton wheel (high heads, about 250-1000 m or more, small discharge), Turgo turbine and cross-flow (Banki-Michell) turbine (small/ micro hydro).
2. Reaction turbines - the runner is completely full of water under pressure, and both pressure and kinetic energy act on it; a draft tube recovers energy at the exit: Francis turbine (mixed flow, medium heads about 30-500 m), Kaplan turbine (axial flow with adjustable blades, low heads about 2-40 m and large discharge), propeller (fixed blades), bulb/ tubular turbines and Deriaz (diagonal) turbines.
Characteristic factors for selecting a turbine (any two):
- Available net head (and its variation): high head - Pelton; medium head - Francis; low head - Kaplan/ propeller.
- Discharge (flow rate) available and its seasonal variation.
- Specific speed, Ns = N√P / H^(5/4): Pelton about 10-35 (single jet), Francis about 60-300, Kaplan about 300-1000 (metric units) - it combines head, power and speed.
Others: efficiency at part load, cavitation risk and turbine setting, required generator speed, sediment load, size and cost.', null, '[{"point": "Impulse turbines: Pelton wheel (also Turgo, cross-flow/ Banki-Michell) - high head, low discharge; water acts at atmospheric pressure as free jets", "marks": 1.5}, {"point": "Reaction turbines: Francis (medium head, mixed flow), Kaplan and propeller (low head, high discharge, axial flow), also bulb/ tubular and Deriaz; runner full of water under pressure", "marks": 1.5}, {"point": "Selection factors (any two, 1 mark each): available head (and its variation); discharge/ flow rate; specific speed Ns = N√P / H^(5/4); also part-load efficiency, cavitation/ setting, speed of generator, cost", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Draw a valve timing diagram for a four stroke engine with clear labels and explain the terms lead, lag and overlap in relation to it.', 'Valve timing diagram (actual, four-stroke petrol engine; typical values). Draw a circle representing crank positions, with TDC at the top and BDC at the bottom, and mark:
- Inlet valve opens (IVO) about 10-20° before TDC.
- Inlet valve closes (IVC) about 30-45° after BDC.
- Spark (or fuel injection in a diesel engine) about 20-35° before TDC.
- Exhaust valve opens (EVO) about 40-55° before BDC.
- Exhaust valve closes (EVC) about 10-20° after TDC.
The arcs between these points show the suction (IVO to IVC, about 230°), compression (IVC to ignition), expansion/ power (to EVO) and exhaust (EVO to EVC, about 240°) processes over two crank revolutions (720°).
Lead: opening a valve before the piston reaches the dead centre. The inlet valve opens before TDC so that it is fully open when the suction stroke starts; the exhaust valve opens before BDC (exhaust lead) so that the burnt gases start to blow down under their own pressure, reducing the work of pushing them out.
Lag: closing a valve after the dead centre. The inlet valve closes after BDC (inlet lag) so that the inertia of the moving charge continues to fill the cylinder and improves volumetric efficiency; the exhaust valve closes after TDC (exhaust lag) so that the momentum of the outgoing gases helps clear the cylinder.
Overlap: the crank angle near TDC at the end of exhaust and the start of suction during which both the inlet and the exhaust valves are open at the same time (from IVO before TDC to EVC after TDC, about 20-40°). It helps scavenging of residual gases and cooling; too much overlap at low speed lets fresh charge escape and exhaust flow back.', null, '[{"point": "Diagram: circle of crank positions with TDC and BDC; IVO about 10-20° before TDC, IVC about 30-45° after BDC, (ignition/ injection about 20-35° before TDC), EVO about 40-55° before BDC, EVC about 10-20° after TDC; suction, compression, expansion and exhaust arcs labelled", "marks": 2}, {"point": "Lead: a valve opens before the dead centre (e.g. inlet before TDC, exhaust before BDC = exhaust lead) - gives time to open fully and blow down exhaust", "marks": 1}, {"point": "Lag: a valve closes after the dead centre (inlet closes after BDC to use the inertia of the charge for better filling; exhaust closes after TDC for scavenging)", "marks": 1}, {"point": "Overlap: period near TDC when both inlet and exhaust valves are open together (IVO before TDC to EVC after TDC, about 20-40°) - helps scavenging; larger in high-speed engines", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A hydraulic press exerts a total load of 3.5 x 10^6 N. This load is carried by two steel rods of equal diameters, supporting the upper head of the press. If the safe stress is 85 N/mm² and E = 210 kN/mm², calculate the diameter of each rod.', 'The two rods share the load equally and are in direct tension.
Load on each rod: P = 3.5 x 10^6 N / 2 = 1.75 x 10^6 N.
Required area: A = P / σ = 1.75 x 10^6 / 85 = 20 588 mm².
Since A = (π/4) d²: d = √(4A/π) = √(4 x 20 588 / π) = √26 214 = 161.9 mm.
Diameter of each rod ≈ 162 mm (use the next standard size, e.g. 165 mm).
Note: the modulus of elasticity is not needed to find the diameter; it would give the strain in each rod, ε = σ/E = 85 / 210 000 = 4.05 x 10^-4 (an extension of about 0.4 mm per metre length).', null, '[{"point": "Load on each rod P = 3.5 x 10^6 / 2 = 1.75 x 10^6 N (direct tension)", "marks": 1.5}, {"point": "Area A = P/σ = 1.75 x 10^6 / 85 = 20 588 mm²", "marks": 1.5}, {"point": "d = √(4A/π) = √(26 214) = 161.9 mm, say 162 mm (E is not needed for the diameter; it would give the extension/ strain = 85/210 000 = 4.05 x 10^-4)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The following wedge is to be made from ϕ50 mm bar stock by forging. Calculate the length of bar stock required if the volume of the metal remains unchanged. (See the figure.)', 'The wedge is 150 mm long and 40 mm wide. Seen from the front, its profile is a rectangle 40 mm long and 40 mm high at the right-hand end (flat top), joined to a sloping part 150 - 40 = 110 mm long whose height falls from 40 mm to 20 mm at the left-hand end.
Area of the side profile:
- Rectangle: 40 x 40 = 1600 mm²
- Trapezium: 110 x (40 + 20)/2 = 110 x 30 = 3300 mm²
- Total = 4900 mm²
Volume of the wedge = 4900 x 40 = 196 000 mm³.
Cross-sectional area of the 50 mm bar = (π/4) x 50² = 1963.5 mm².
Since the volume is unchanged in forging: length of bar stock L = 196 000 / 1963.5 = 99.8 mm ≈ 100 mm.
(In practice an allowance for scale loss and flash is added, typically a few per cent.)', null, '[{"point": "Volume of wedge: side profile = rectangle 40 x 40 (flat-topped part) + trapezium 110 long with heights 40 and 20; area = 1600 + 110 x (40 + 20)/2 = 1600 + 3300 = 4900 mm²", "marks": 2}, {"point": "Volume = 4900 x 40 (width) = 196 000 mm³", "marks": 1}, {"point": "Bar area = (π/4) x 50² = 1963.5 mm²; length L = 196 000 / 1963.5 ≈ 99.8 mm (about 100 mm, plus allowance for scale/ losses in practice)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), '/papers/me/tech3-mechanical-2012-wedge.png')
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
During the 15th Session of the Conference of Parties (COP15) of the United Nations Framework Convention on Climate Change (UNFCCC) in Copenhagen in 2009, the Royal Government of Bhutan (RGOB) committed to remain carbon neutral, ensuring that the country''s greenhouse gas (GHG) emissions will remain less than the sequestration capacity of its forests for all times. Bhutan has good hydropower potential, an environmentally clean source of energy relieving the country from fears of enormous emissions otherwise likely from consumption and utilization of unsustainable energy, which is the case with high emitting countries. However, transportation is the sector in the country which is completely dependent on fossil fuel, a highly emission-intensive energy source. Accordingly, the Economic Development Policy 2010 of RGOB has identified reduction in dependency on fossil fuel, especially in transportation, as one of the strategies for low emission development in the country. The particular strategy requires planning and implementation of an environmentally sustainable transport system. In this regard, introduction of a hydrogen economy is felt appropriate and timely in an effort to reduce dependency on fossil fuel and save the country from the adverse impact of climate change.
As a Mechanical Engineer of the modern world concerned with environmental sustainability of engineering solutions, you are proposing a project titled "DNH for GNH", meaning "Driving the Nation with Hydrogen for Gross National Happiness", to the RGOB, a project on introducing sustainable transport in Bhutan which will adopt hydrogen fuel cell technology for vehicles.

1. Describe the proposed technology and the infrastructures required to be established for the successful implementation of the project. (30 marks)', 'Proposed technology - hydrogen fuel cell electric vehicles (FCEVs):
A fuel cell converts the chemical energy of hydrogen directly into electricity. In the proton exchange membrane (PEM) fuel cell used in vehicles, hydrogen is fed to the anode, where a platinum catalyst splits it into protons and electrons (H2 -> 2H+ + 2e-). The protons pass through the polymer membrane to the cathode, while the electrons flow through the external circuit as DC current to power the vehicle, and at the cathode they combine with oxygen from the air to form water (O2 + 4H+ + 4e- -> 2H2O). The only exhaust is water vapour and heat. Many cells are stacked to give the required voltage; efficiency is about 40-60%, roughly twice that of a petrol engine.
The FCEV has: the fuel cell stack; carbon-fibre high-pressure hydrogen tanks (350-700 bar); an air compressor, humidifier and cooling system; a DC-DC converter and power control unit; a battery or supercapacitor that stores regenerative braking energy and supplies peaks; an inverter and electric traction motor. It refuels in 3-5 minutes and has a range of about 400-600 km, which suits buses, trucks, taxis and long-distance travel on Bhutan''s mountain highways.
Infrastructure required:
1. Hydrogen production: ''green hydrogen'' by electrolysis of water (alkaline or PEM electrolysers) using clean, surplus or off-peak hydropower, with water purification; plants located near hydropower stations or main towns.
2. Compression, storage and distribution: compressors and high-pressure storage (or liquefaction), tube trailers for transport by road, and later pipelines in towns.
3. Refuelling stations in the main towns (Thimphu, Phuentsholing, Paro, Gelephu, Samdrup Jongkhar and others) and along the national highways, with dispensers, storage and safety systems.
4. Vehicles: import or assembly of fuel cell buses, taxis and utility vehicles, starting with public transport and government fleets.
5. Workshops, spare parts and trained technicians; training for drivers, fire and rescue services.
6. Regulations, codes and standards for hydrogen production, storage, transport and vehicles (pressure vessels, leak detection, ventilation, fire safety), with testing and certification.
7. Policy and finance: incentives (tax exemptions, subsidies, priority licensing), public-private partnerships, climate finance (Green Climate Fund, carbon credits), R&D and partnerships with countries and companies experienced in hydrogen.
Implementation should be phased: feasibility and cost study, pilot project (e.g. city buses in Thimphu), evaluation, and then scale-up.', null, '[{"point": "Fuel cell technology: PEM fuel cell - anode H2 -> 2H+ + 2e-, electrons through external circuit (DC power), protons through membrane, cathode O2 + 4H+ + 4e- -> 2H2O; only water and heat emitted; stack of cells; efficiency about 40-60%", "marks": 6}, {"point": "Fuel cell electric vehicle (FCEV): fuel cell stack, high-pressure hydrogen tanks (350/700 bar carbon-fibre), DC-DC converter, battery/ supercapacitor buffer with regenerative braking, inverter and electric traction motor, power control unit, cooling and air supply; refuelling in 3-5 min, range 400-600 km; suitable for buses, trucks, taxis", "marks": 6}, {"point": "Hydrogen production: electrolysis of water (alkaline, PEM) using surplus/ off-peak hydropower = green hydrogen; water treatment; electrolyser plants near hydropower stations/ load centres", "marks": 5}, {"point": "Storage and distribution: compression (350-700 bar) or liquefaction, storage tanks, tube trailers/ pipelines; refuelling stations along highways and towns (Thimphu, Phuentsholing, Paro, Gelephu, Samdrup Jongkhar...) with dispensers, compressors, safety systems", "marks": 5}, {"point": "Supporting infrastructure: codes, standards and safety regulations (leak detection, ventilation, fire), testing and certification, maintenance workshops and spare parts, training of technicians/ drivers, policy and financing (tax incentives, pilot fleet, PPP, climate funds), R&D and partnerships", "marks": 5}, {"point": "Implementation plan: feasibility study, pilot (city buses/ government fleet), phased scale-up, monitoring and evaluation", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2012-case1', 1, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 18.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 7.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
During the 15th Session of the Conference of Parties (COP15) of the United Nations Framework Convention on Climate Change (UNFCCC) in Copenhagen in 2009, the Royal Government of Bhutan (RGOB) committed to remain carbon neutral, ensuring that the country''s greenhouse gas (GHG) emissions will remain less than the sequestration capacity of its forests for all times. Bhutan has good hydropower potential, an environmentally clean source of energy relieving the country from fears of enormous emissions otherwise likely from consumption and utilization of unsustainable energy, which is the case with high emitting countries. However, transportation is the sector in the country which is completely dependent on fossil fuel, a highly emission-intensive energy source. Accordingly, the Economic Development Policy 2010 of RGOB has identified reduction in dependency on fossil fuel, especially in transportation, as one of the strategies for low emission development in the country. The particular strategy requires planning and implementation of an environmentally sustainable transport system. In this regard, introduction of a hydrogen economy is felt appropriate and timely in an effort to reduce dependency on fossil fuel and save the country from the adverse impact of climate change.
As a Mechanical Engineer of the modern world concerned with environmental sustainability of engineering solutions, you are proposing a project titled "DNH for GNH", meaning "Driving the Nation with Hydrogen for Gross National Happiness", to the RGOB, a project on introducing sustainable transport in Bhutan which will adopt hydrogen fuel cell technology for vehicles.

2. What edge does Bhutan have in implementing such a project? (10 marks)', 'Bhutan''s advantages:
1. Abundant clean renewable energy: large hydropower potential (about 30 GW quoted in 2012, later estimates higher), with surplus electricity especially in the monsoon; hydrogen made from this power by electrolysis is ''green'' and can store seasonal surplus energy instead of selling it cheaply.
2. Plenty of clean fresh water from rivers fed by glaciers and monsoon rain - the raw material for electrolysis.
3. Strong policy and political will: the Constitution and the philosophy of Gross National Happiness put environmental conservation at the centre; the carbon neutral pledge of 2009; the Economic Development Policy 2010 already aims to cut fossil fuel use in transport; stable, government-led planning.
4. Small size: a small vehicle fleet, a few main highways and towns, so a pilot and a basic refuelling network are manageable.
5. Economic motive: all fossil fuel is imported, costing scarce foreign exchange (rupees); replacing it with home-made hydrogen improves energy security and the trade balance.
6. International goodwill and access to climate finance, technology partnerships and carbon markets as a carbon-negative country.', null, '[{"point": "Abundant clean, renewable hydropower (about 30 GW potential quoted in 2012; surplus in summer) to make green hydrogen by electrolysis at low cost", "marks": 3}, {"point": "Plenty of clean water from rivers and glaciers", "marks": 2}, {"point": "Strong policy commitment: Constitution/ GNH, carbon neutral pledge (2009), Economic Development Policy 2010 on reducing fossil fuel in transport; political stability and government-led planning", "marks": 2}, {"point": "Small country and vehicle fleet, few highways - easier pilot and refuelling network; high fuel import bill gives economic motive; access to climate finance/ international goodwill", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2012-case1', 2, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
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
  values ('ME', 'passage', 'Case 1
During the 15th Session of the Conference of Parties (COP15) of the United Nations Framework Convention on Climate Change (UNFCCC) in Copenhagen in 2009, the Royal Government of Bhutan (RGOB) committed to remain carbon neutral, ensuring that the country''s greenhouse gas (GHG) emissions will remain less than the sequestration capacity of its forests for all times. Bhutan has good hydropower potential, an environmentally clean source of energy relieving the country from fears of enormous emissions otherwise likely from consumption and utilization of unsustainable energy, which is the case with high emitting countries. However, transportation is the sector in the country which is completely dependent on fossil fuel, a highly emission-intensive energy source. Accordingly, the Economic Development Policy 2010 of RGOB has identified reduction in dependency on fossil fuel, especially in transportation, as one of the strategies for low emission development in the country. The particular strategy requires planning and implementation of an environmentally sustainable transport system. In this regard, introduction of a hydrogen economy is felt appropriate and timely in an effort to reduce dependency on fossil fuel and save the country from the adverse impact of climate change.
As a Mechanical Engineer of the modern world concerned with environmental sustainability of engineering solutions, you are proposing a project titled "DNH for GNH", meaning "Driving the Nation with Hydrogen for Gross National Happiness", to the RGOB, a project on introducing sustainable transport in Bhutan which will adopt hydrogen fuel cell technology for vehicles.

3. How will the project contribute to the Carbon Neutral Policy of the RGOB? (10 marks)', 'Contribution to the Carbon Neutral Policy:
1. Transport is the sector that depends completely on imported fossil fuel and is one of the largest and fastest-growing sources of Bhutan''s energy-related greenhouse gas emissions. Fuel cell vehicles emit only water vapour, so replacing petrol and diesel vehicles removes their tailpipe CO2.
2. Because the hydrogen is made with hydropower, the life-cycle emissions are close to zero (unlike hydrogen from natural gas), so emissions stay well below the sequestration capacity of the forests even as the economy and vehicle numbers grow.
3. It reduces pressure on forests and keeps the forest carbon sink intact, which is the basis of the carbon neutral pledge.
4. Co-benefits: cleaner air in towns (no particulate matter, NOx or CO), less noise, better public health; energy security and savings on fuel imports; productive use and storage of surplus hydropower; green jobs and new skills; possible carbon credits and climate finance.
5. It shows the world a model of low-emission development in line with GNH and strengthens Bhutan''s position as a carbon-negative country.', null, '[{"point": "Replaces fossil fuel in transport - the largest and fastest-growing source of energy-related CO2; FCEVs emit only water, so zero tailpipe GHG; with hydropower hydrogen, near-zero life-cycle emissions", "marks": 4}, {"point": "Keeps national emissions below forest sequestration as the economy and vehicle numbers grow; lowers pressure to clear forests", "marks": 2}, {"point": "Co-benefits: cleaner urban air (no PM, NOx, CO), less noise, energy security, use of surplus hydropower/ energy storage, green jobs, possible carbon credits/ climate finance, supports GNH", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2012-case1', 3, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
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
  values ('ME', 'passage', 'Case 2
Bhutanese textiles have inherent intricacy in design that has been achieved only through traditional weaving skill so far. Duplicate designs are produced and available in the market at cheap prices but they lack several qualities that are achieved by traditional weaving. However, traditional weaving is laborious, strenuous and time consuming. Besides these drawbacks, not all Bhutanese have the requisite skills in traditional weaving. Moreover, it is not favourable for mass production, because of which original Bhutanese woven textiles are expensive and unaffordable to many. As a result, the country depends on import of textiles, even for the main clothing needs, i.e. Ghos and Kiras, besides other apparels. If Bhutanese textiles are to be made cheaper and affordable to all, the following should be addressed besides facilitating trainings on skills development:
- Time consumption should be reduced.
- Weaving should be made less laborious and less strenuous.
- Designs should be made easily replicable but indigenous intricacy should be maintained.
In this regard, it is felt that introduction of appropriate technology will address the above drawbacks/issues and make traditional Bhutanese weaving favourable for mass production and make products cheaper than today. This would also generate immense employment opportunities for Bhutanese women.

As a Mechanical Engineer, how will you revolutionise the Bhutanese traditional weaving method with the introduction of modern technology? Present your proposal. (50 marks)', 'Proposal: ''Mechanising Bhutanese weaving while keeping its heart''
1. Problem analysis: Traditional Bhutanese textiles are woven on back-strap looms and horizontal frame (pedal) looms; intricate motifs (e.g. thrima, sapma, kushung designs) are made by hand-inserting supplementary weft threads pick by pick. A kira can take weeks to months. The posture is strenuous, skills are scarce, output is low and prices are high, so cheap imported machine-printed copies dominate the market. Objectives: reduce weaving time and physical effort, make designs replicable while keeping their intricacy, lower cost, and create jobs, especially for women.
2. Improved, ergonomic looms: replace back-strap looms with adjustable frame/ treadle looms designed for comfort (proper seat height, reach, lighting); add a fly-shuttle or rapier picking mechanism, automatic cloth take-up and warp let-off, a ratchet beam, and motor- or pedal-driven warping and bobbin winding machines. These alone can raise productivity several times and reduce fatigue.
3. Pattern mechanisation: fit dobby mechanisms for geometric patterns and Jacquard heads - mechanical with punched cards or electronic, computer-controlled - for complex motifs. Digitise traditional designs with textile CAD software into a design library so any pattern can be reproduced exactly and quickly; the weaver selects the design and the machine lifts the correct warp threads. For plain body cloth, use semi-automatic or power looms (rapier/ shuttle) run on clean hydropower. A hybrid approach keeps authenticity: the machine weaves the ground cloth and the repeat patterns, while artisans add special hand-woven motifs for premium products.
4. Supporting processes: small mechanised units for spinning and yarn preparation, dyeing (including natural dyes with controlled temperature vats), and finishing (washing, pressing); quality control and grading.
5. Implementation plan: (a) survey and design study with weavers and the textile academy/ cottage and small industry bodies; (b) design and prototype looms, fabricating and maintaining them locally where possible (local workshops, technical training institutes); (c) pilot weaving centre or cooperative in a weaving region (e.g. Lhuentse, Trashiyangtse, Bumthang, Thimphu); (d) training of weavers in machine operation, maintenance and digital design; (e) financing through soft loans, government support, public-private partnership and donors; (f) marketing - common brand, certification and geographical-indication style labels to distinguish genuine Bhutanese textiles from imports; (g) monitoring and scale-up.
6. Benefits: much shorter weaving time and less physical strain; consistent quality and replicable intricate designs; lower prices so gho and kira are affordable; import substitution and savings in foreign exchange; employment and income for rural women and youth; preservation and documentation of traditional designs.
7. Challenges and mitigation: possible loss of the value of hand-woven originals (keep a premium hand-woven line and label machine-made cloth honestly); capital cost (phased, cooperative ownership, subsidies); maintenance and spare parts (local technicians); protecting designs from copying (design registration); keeping weaving culture alive (training, festivals, heritage pieces).', null, '[{"point": "Introduction/ problem analysis: back-strap and frame looms, hand-picked supplementary-weft patterns (thrima, sapma, kushung), slow (weeks-months per kira), strenuous posture, skill shortage, imports; objectives - reduce time and effort, replicate designs, keep intricacy, cut cost, jobs for women", "marks": 8}, {"point": "Technology 1 - improved and semi-automatic looms: ergonomic adjustable frame/ treadle looms replacing back-strap looms, fly-shuttle, take-up and let-off mechanisms, warping drums and sectional warping, pedal/ motor-driven yarn winding, ergonomic seats", "marks": 10}, {"point": "Technology 2 - patterning: dobby and Jacquard (mechanical or electronic/ computer-controlled) looms to store and repeat intricate patterns; CAD textile design software to digitise traditional motifs into a library; rapier/ power looms for plain parts; hybrid (machine ground cloth, hand-inserted supplementary motifs) to keep authenticity", "marks": 12}, {"point": "Supporting processes: mechanised spinning, dyeing (natural dye units), finishing; quality standards, ''Made in Bhutan''/ geographical indication labels to distinguish from imports; use clean hydropower", "marks": 6}, {"point": "Implementation: pilot weaving centre/ cooperative, training (TTIs, Textile Academy), design and local fabrication/ maintenance of looms, financing (soft loans, PPP), marketing; phased plan", "marks": 8}, {"point": "Benefits and challenges: lower cost, more output, affordable gho/ kira, import substitution, jobs for women, cultural preservation; risks - loss of hand-woven value, capital cost, maintenance, need to protect designs - with mitigation", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 50,
    5400, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Mechanical Engineering", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-mech2012-case2', 1, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 30.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 12.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 7.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In engineering economics, the present worth P of an amount F to be received n years from now at an interest rate i per year (compounded annually) is', null, 'Discounting a future sum: P = F/(1 + i)^n; the single-payment present worth factor is (P/F, i, n) = 1/(1 + i)^n.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'P = F·i / n', false, 1), ('B', 'P = F(1 + n·i)', false, 2), ('C', 'P = F(1 + i)^n', false, 3), ('D', 'P = F / (1 + i)^n', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a thin spherical shell of internal diameter d and wall thickness t under internal pressure p, the hoop stress is', null, 'For a thin sphere the force p(πd²/4) is resisted by the wall area πdt, so the stress (equal in all directions) is pd/4t - half the hoop stress of a cylinder of the same d and t.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2pd/t', false, 1), ('B', 'pd/2t', false, 2), ('C', 'pd/4t', true, 3), ('D', 'pd/t', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The efficiency of a square-threaded power screw is maximum when the helix angle α is (φ = angle of friction)', null, 'Efficiency η = tan α / tan(α + φ) is maximum when α = 45° − φ/2, giving η_max = (1 − sin φ)/(1 + sin φ).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Equal to φ', false, 1), ('B', '90° − φ', false, 2), ('C', '45° + φ/2', false, 3), ('D', '45° − φ/2', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Two springs of stiffness k1 and k2 are connected in series. Their equivalent stiffness is', null, 'In series both springs carry the same load and the deflections add: 1/k = 1/k1 + 1/k2, so k = k1·k2/(k1 + k2). In parallel the stiffnesses add (k1 + k2).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '(k1 + k2) / 2', false, 1), ('B', 'k1·k2 / (k1 + k2)', true, 2), ('C', '√(k1·k2)', false, 3), ('D', 'k1 + k2', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which type of bearing is designed mainly to carry an axial load on a rotating shaft?', null, 'Thrust bearings (pivot, collar or thrust ball bearings) support loads acting along the shaft axis; journal, needle and cylindrical roller bearings carry mainly radial loads.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'mechanical-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Mechanical Engineering): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'mechanical-engineering'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Journal bearing', false, 1), ('B', 'Needle roller bearing', false, 2), ('C', 'Thrust (pivot or collar) bearing', true, 3), ('D', 'Cylindrical roller bearing', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
commit;

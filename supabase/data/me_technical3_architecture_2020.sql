-- ME Paper III (Technical, Architecture): BCSE 2020, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'architecture', 'Architecture' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'architecture') is null then raise exception 'unknown specialisation architecture'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The minimum thickness of a wall where single Flemish bond can be used is', null, 'Single Flemish bond (Flemish face, English-type backing) needs a wall at least one and a half bricks thick.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Architecture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'One-brick thick', false, 1), ('B', 'Two-brick thick', false, 2), ('C', 'One and half-brick thick', true, 3), ('D', 'Half-brick thick', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A Rock-cut style of architecture is presented by __________________ in India.', null, 'The Kailasa Temple at Ellora was carved downwards out of a single rock (8th century).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Architecture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Kailasa Temple, Ellora', true, 1), ('B', 'Kandariya Mahadeva Temple, Khajuraho', false, 2), ('C', 'Shyama Rama Temple, Bishnupur', false, 3), ('D', 'Sanchi Stupa, Sanchi', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A part of the structure which is in direct contact with the ground to which the loads are transmitted is called', null, 'The foundation is in direct contact with the ground and transfers the loads to it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Architecture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Wall', false, 1), ('B', 'Slab', false, 2), ('C', 'Foundation', true, 3), ('D', 'Column', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Following are the theories of proportions followed by architects over ages EXCEPT', null, 'Renaissance theories, the Golden Section and the classical orders are theories of proportion; ''Romanian theories'' is not.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Architecture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Golden Section', false, 1), ('B', 'Classical orders', false, 2), ('C', 'Romanian Theories', true, 3), ('D', 'Renaissance Theories', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In 1907, His Majesty Gongsar Ugyen Wangchuck was crowned as the first Monarch of Bhutan marking the establishment of highly revered Wangchuck dynasty. The first court of Wangchuck dynasty was started in', null, 'Wangduechhoeling Palace in Bumthang was the first palace and seat of the court of the Wangchuck dynasty.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Architecture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Thruepang Palace, Trongsa', false, 1), ('B', 'Wangduechhoeling Palace, Bumthang', true, 2), ('C', 'Ugyen Pelri Palace, Paro', false, 3), ('D', 'Kuenga Rabten, Trongsa', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the year 2001, the World Trade Centre in New York was destroyed by a devastating act of terrorism and it has been concluded that collapse of the structure was due to', null, 'Fire weakened the structural steel of the towers until the floors and columns collapsed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Architecture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'thermal performance failure of reinforcement steel in rcc.', false, 1), ('B', 'thermal performance failure of structural steel.', true, 2), ('C', 'foundation failure.', false, 3), ('D', 'wind load failure.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Solar energy is very critical when it comes to sustainable building design and solar energy can be used for lighting a house. Which of the following lamps can be directly connected to solar cell?', null, 'LEDs run on low-voltage direct current, so they can be powered directly by solar cells/ batteries.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Architecture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Incandescent lamp', false, 1), ('B', 'Metal Halide lamp', false, 2), ('C', 'Light Emitting Diode lamp', true, 3), ('D', 'Compact Fluorescent Lamp', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Neo-classical movement in the 18th century began a reaction against', null, 'Neoclassicism reacted against the ornate Baroque (and Rococo) styles.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Architecture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Baroque style', true, 1), ('B', 'Renaissance style', false, 2), ('C', 'Gothic style', false, 3), ('D', 'Romanesque style', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The property of concrete measured by the slump test is', null, 'The slump test measures the workability (consistency) of fresh concrete.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Architecture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Durability', false, 1), ('B', 'Workability', true, 2), ('C', 'Strength', false, 3), ('D', 'Hardness', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Following are the methods for soil testing for the foundation EXCEPT', null, 'Trial pits, bore holes and plate load tests investigate soil; ''non-destructive test'' is used on structures, not foundation soil.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Architecture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Trial pit', false, 1), ('B', 'Load test', false, 2), ('C', 'Bore holes', false, 3), ('D', 'Non-destructive test', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '______________ is the horizontal member of a shutter that subdivides a window.', null, 'A transom is the horizontal bar that divides a window; a mullion is the vertical one.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Architecture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Transom', true, 1), ('B', 'Purlin', false, 2), ('C', 'Mullion', false, 3), ('D', 'Reveal', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Plumbing and sanitary fittings is noted to be an important aspect of building construction. S-trap for WC is designed for outlet through', null, 'An S-trap WC discharges vertically through the floor; a P-trap discharges through the wall.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Architecture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above', false, 1), ('B', 'Floor', true, 2), ('C', 'Beam', false, 3), ('D', 'Wall', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A combination of colours forming an equilateral triangle in colour wheel is called', null, 'Three hues equally spaced (an equilateral triangle) on the colour wheel form a triad.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Architecture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Split complementary scheme', false, 1), ('B', 'Analogue scheme', false, 2), ('C', 'Triad scheme', true, 3), ('D', 'Double complementary scheme', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '“Villa Savoye” in Paris is an example of', null, 'Le Corbusier''s Villa Savoye (1931) is a landmark of Modernism (his five points of architecture).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Architecture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Deconstructivism', false, 1), ('B', 'Post Modernism', false, 2), ('C', 'Eclecticism', false, 3), ('D', 'Modernism', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Italian Renaissance architects based their theories and practices on', null, 'Renaissance architects (Brunelleschi, Alberti, Palladio) studied Roman ruins and Vitruvius.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Architecture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Classical Gothic', false, 1), ('B', 'Classical Roman', true, 2), ('C', 'Anthropometry', false, 3), ('D', 'Classical Greek', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What will be the number of lamps, each having 400 lumens, required to obtain an average illuminance of 100 lux in a 4m × 3m rectangular room?', null, 'Lumens needed = 100 lux × 12 m² = 1,200 lm; 1,200 / 400 = 3 lamps (ignoring utilisation and maintenance factors).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Architecture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4', false, 1), ('B', '2', false, 2), ('C', '6', false, 3), ('D', '3', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For a two-way RCC slab, the length to width (L/W) ratio should be', null, 'A slab spans two ways when the long/ short span ratio is not more than 2.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Architecture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.5 ≤ L/W ≤ 2', true, 1), ('B', '2.0 ≤ L/W ≤ 3', false, 2), ('C', '2.5 ≤ L/W ≤ 4', false, 3), ('D', '0.0 ≤ L/W ≤ 0.5', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Match the land use in Column I with the prime activities in Column II.
Column I: i. Commercial; ii. Public and semi-public; iii. Recreational; iv. Transportation
Column II: W. Crematorium and burial grounds; X. Truck terminals; Y. Hotels; Z. Parks and gardens', null, 'Commercial - hotels; public and semi-public - crematorium and burial grounds; recreational - parks and gardens; transportation - truck terminals.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Architecture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'i - Z, ii – X, iii - W, iv – Y', false, 1), ('B', 'i – Y, ii – W, iii – X, iv – Z', false, 2), ('C', 'i – W, ii – Z, iii – Y, iv – X', false, 3), ('D', 'i – Y, ii – W, iii – Z, iv – X', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following pairs of an architect and a saying or idea is TRUE?', null, 'Venturi answered Mies''s ''less is more'' with ''less is a bore''; the others are mismatched (Le Corbusier, Sullivan, Wright).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Architecture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mies van der Rohe – form follows function.', false, 1), ('B', 'Le Corbusier – organic architecture.', false, 2), ('C', 'Frank Lloyd Wright – a house is a machine for living.', false, 3), ('D', 'Robert Venturi – less is a bore.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Solar window is an important consideration taken into account while working on sustainable building design and it is framed within certain time during the day from between June 21 st and December 22nd. What is the time frame considered for solar window?', null, 'The solar window is the part of the sky between the summer and winter solstice sun paths from 9 am to 3 pm.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Architecture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10 am to 2 pm', false, 1), ('B', '9 am to 3 pm', true, 2), ('C', '10 am to 3 pm', false, 3), ('D', '11 am to 4 pm', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Simply supported, continuous and cantilevered are method used for structural design of', null, 'Simply supported, continuous and cantilever are support conditions used in designing both beams and slabs.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Architecture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Beam and slab', true, 1), ('B', 'Slab', false, 2), ('C', 'Column', false, 3), ('D', 'Beam', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The structure shown in the below picture is a work of which famous architect?', null, 'The photo shows the Messner Mountain Museum Corones (Italy) by Zaha Hadid.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Architecture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), '/papers/me/tech3-arch-2020-mcq30.png')
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Zaha Hadid', true, 1), ('B', 'Ricardo Legorreta', false, 2), ('C', 'Santiago Calatrava', false, 3), ('D', 'Renzo Piano', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write a short note on the following principles of design.

a) Axis (1 mark)', 'a) Axis: a line, usually imaginary, between two points in space about which forms and spaces are arranged regularly or irregularly. It is the most elementary means of organising a design; it guides movement and frames views - for example the main axis of a formal garden or a processional route to a temple.', null, '[{"point": "Axis: an imaginary line through space or a building about which forms and spaces are arranged; organises movement and views (e.g. Mughal gardens, a dzong''s central axis)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Architecture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2020-s1', 1, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write a short note on the following principles of design.

b) Symmetry (1 mark)', 'b) Symmetry: the balanced distribution of equal forms and spaces about a common line (bilateral symmetry) or a centre point (radial symmetry). It creates order, stability and formality - for example the Taj Mahal.', null, '[{"point": "Symmetry: balanced, mirror-image arrangement of equal forms about an axis or centre (bilateral or radial); gives order and formality (e.g. Taj Mahal)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Architecture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2020-s1', 2, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write a short note on the following principles of design.

c) Rhythm (1 mark)', 'c) Rhythm: the regular or harmonious repetition of lines, shapes, forms or colours - such as columns, windows or bays along a facade - which gives a sense of movement and continuity.', null, '[{"point": "Rhythm: regular or patterned repetition of elements (columns, windows, bays) that creates movement and continuity", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Architecture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2020-s1', 3, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write a short note on the following principles of design.

d) Hierarchy (1 mark)', 'd) Hierarchy: the articulation of the importance of a form or space by its size, unique shape or strategic location, so that it stands out from the rest - for example the main entrance, a dome, or the central tower (utse) of a dzong.', null, '[{"point": "Hierarchy: making an element important by size, shape or position (e.g. the main entrance, the utse/ central tower of a dzong)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Architecture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2020-s1', 4, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'S1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Write a short note on the following principles of design.

e) Harmony (1 mark)', 'e) Harmony: the pleasing agreement and consistency of all parts - in form, proportion, scale, materials, texture and colour - so that the building reads as a unified whole and fits its setting.', null, '[{"point": "Harmony: pleasing agreement of the parts - consistent form, scale, materials and colours - so that the whole looks unified", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Architecture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2020-s1', 5, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'S1e', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S1e' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1e';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'List down five climatic elements affecting the built environment. (5 marks)', '(1) Solar radiation - heat gain through roofs, walls and windows, daylight; affects orientation and shading. (2) Air temperature (and its daily and seasonal range) - sets heating and cooling needs, insulation and thermal mass. (3) Humidity - affects comfort, condensation, mould and the need for ventilation. (4) Wind (air movement) - natural ventilation and cooling, but also heat loss and wind loads; affects openings and siting. (5) Precipitation - rain, snow and hail affect roof pitch, overhangs, drainage and waterproofing. Sky condition (cloud cover) also affects daylight and radiation.', null, '[{"point": "Any five, 1 mark each, with effect: solar radiation (sunshine); air temperature; humidity; wind/ air movement; precipitation (rain, snow, hail); also sky condition/ cloud cover", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Architecture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A comprehensive Development Control Regulation has been prescribed for Thimphu Thromde and similarly for other Thromdes also. You as an upcoming practitioner in the field of construction, list down two advantages and two disadvantages of the regulation and discuss each of them briefly. (5 marks)', 'Advantages: (1) Orderly, planned development - zoning by precinct, maximum plot coverage, setbacks, building height and floor area ratio keep density in line with roads, water, sewerage and other services, and ensure every building gets light, ventilation and access; this prevents congested, unplanned growth. (2) Safety, liveability and identity - rules on fire access, parking, open space, structural/ seismic safety and the use of traditional Bhutanese architectural elements protect residents and keep the character of the town; the same written rules apply to everyone, which makes approvals transparent.
Disadvantages: (1) Rigidity - uniform rules (fixed setbacks, heights, prescribed roof forms and elements) can limit creative and site-specific design, and may not suit small, odd-shaped or steep plots, leading to wasted land or awkward buildings. (2) Cost and delay - meeting the requirements and getting approvals takes time and money; reduced coverage or height lowers the owner''s returns; and if the regulation is not updated or is enforced unevenly it can lag behind the needs of a growing town.', null, '[{"point": "Advantage 1 discussed, e.g. orderly planned growth: land use zoning, coverage, setbacks, height and FAR control density and keep light, ventilation, access and services adequate", "marks": 1.25}, {"point": "Advantage 2 discussed, e.g. safety and identity: fire access, seismic/ structural safety, parking, protection of traditional architecture and heritage, open spaces; transparent, equal rules for all", "marks": 1.25}, {"point": "Disadvantage 1 discussed, e.g. rigidity: uniform rules limit design creativity and site-specific solutions; may not suit odd or sloping plots", "marks": 1.25}, {"point": "Disadvantage 2 discussed, e.g. cost and delay: more paperwork and approval time, higher construction cost, smaller buildable area for owners; rules can lag behind needs or be enforced unevenly", "marks": 1.25}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Architecture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I

Question 1. Sketch the detail elevation of a Payab Gochu and label all the elements. (15 marks)', 'The answer is a sketch: a neat front elevation, to scale (e.g. 1:20), of a traditional Bhutanese timber door assembly (gochu, the door of a dzong, lhakhang or house) with all its parts labelled. Working upwards it should show: (1) the raised timber threshold (sill) set on the stone or masonry base; (2) the two door posts (jambs) framing the opening, with stepped and shouldered profiles; (3) the double-leaf door shutters, panelled and often studded or carved, hinged on pivots; (4) the lintel spanning the opening, its ends projecting beyond the posts; (5) above the lintel, layered timber courses - a band of small projecting blocks (like dentils) and stepped cornice bands that widen upwards; (6) the carved and painted frieze at the top with traditional motifs and colours. Labels should use the traditional Dzongkha names of the parts with their English equivalents, and the sketch should show the proportions and the stepped outline typical of Bhutanese door and window frames.', null, '[{"point": "Clear, proportioned front elevation of the traditional timber door assembly, drawn to a stated scale, from threshold to the top of the frame", "marks": 4}, {"point": "Main elements labelled: raised timber threshold/ sill; door posts (jambs) with stepped/ shouldered ends; lintel; layered timber courses above the lintel (projecting blocks/ cornice bands); double-leaf panelled door shutters", "marks": 6}, {"point": "Decorative details shown and labelled: carved and painted bands and motifs, projecting lintel ends, top frieze; traditional colours", "marks": 3}, {"point": "Neatness, proportion and correct traditional terminology", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Architecture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2020-case1', 1, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I

Question 2. Compare or contrast different types of vernacular architecture in Bhutan. (20 marks)', 'Bhutan''s vernacular houses share a common logic - animals and storage below, living quarters and the choesham above, an open attic under a raised pitched roof, and decorated timber windows - but differ by region, climate and the materials at hand.
Rammed earth houses dominate the western and central valleys (Paro, Thimphu, Punakha, Wangdue, Haa): walls of moist earth pounded in timber formwork, 0.6-0.9 m thick, giving high thermal mass that evens out day-night temperatures; the upper storey often has timber frame walls with rabsel, and the attic is open for drying produce. They are built by village communities with simple tools but are weak at corners and when wet.
Stone masonry houses are common in central and eastern Bhutan and at higher altitudes where stone is plentiful: random rubble walls in mud mortar, smaller openings and compact plans for warmth; they are durable but, without through-stones and bands, vulnerable to earthquakes (as in 2009 and 2011).
In the warm, wet south and parts of the east, houses are lighter: timber or bamboo frames, ekra walls (woven bamboo plastered with mud), raised floors or stilts against damp and pests, and steep roofs (thatch, bamboo, later CGI) with deep eaves for heavy rain. Highland herders use yak-hair tents and simple stone huts.
Comparison: rammed earth and stone houses are heavy, thermally massive, two-to-three storeys and suit cold, dry climates; timber and bamboo houses are light, ventilated and suit hot, humid climates; heavy houses perform worse in earthquakes than light timber ones; all use local, low-energy materials and community labour, and all share the traditional form, roof and decorative language that gives Bhutan its architectural identity.', null, '[{"point": "Rammed earth houses (west and central valleys - Paro, Thimphu, Punakha, Wangdue): thick pounded-earth walls, timber upper storey, rabsel, open attic; thermal mass", "marks": 5}, {"point": "Stone masonry houses (central and eastern Bhutan, highlands): random rubble in mud mortar, smaller openings; local stone; seismic weaknesses", "marks": 5}, {"point": "Timber/ bamboo and wattle-and-daub houses (southern and eastern lowlands): light frames, ekra (bamboo woven and plastered), raised floors/ stilts, steep roofs for heavy rain; nomadic yak-hair tents (highlanders)", "marks": 4}, {"point": "Comparison: materials, climate response, form and spatial organisation (animals below, living above, choesham, attic), construction method and skills, durability and seismic behaviour; common features (sloping roof, rabsel, painted timber)", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Architecture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2020-case1', 2, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I

Question 3. Discuss the importance of sustainability in modern Bhutanese architecture. (15 marks)', 'Sustainability is central to modern Bhutanese architecture because Gross National Happiness and the Constitution give priority to environmental conservation and culture, while rapid urbanisation (Thimphu, Phuentsholing, Gelephu) is increasing energy use, imported materials (cement, steel, glass) and pressure on land and water. Many new concrete buildings are cold in winter and rely on electric heating; poor drainage and slope cutting cause landslides.
Environmental strategies: orient buildings to use the winter sun (south-facing glazing, thermal mass, insulation of roofs and walls, double glazing), use daylight and natural ventilation, efficient lighting and appliances and solar water heating, harvest rainwater and treat wastewater, manage solid waste, and respect slopes, streams and green open spaces.
Materials and culture: use local, low-embodied-energy materials - stone, timber, rammed earth, bamboo, compressed stabilised earth blocks - and learn from vernacular houses that responded to climate and site; adapt traditional forms (pitched roofs, rabsel, attics) to modern needs rather than applying them as decoration, and make buildings earthquake safe.
Benefits: lower running costs and dependence on imports, healthier and more comfortable buildings, local jobs and the survival of traditional crafts, and a built environment that keeps Bhutan''s identity while meeting the needs of future generations.', null, '[{"point": "Why it matters: GNH and the constitutional commitment to environment, climate change, rapid urbanisation, energy and imported materials, cultural continuity", "marks": 4}, {"point": "Environmental strategies: passive solar design and orientation, insulation, daylight and ventilation, energy efficiency and renewables, rainwater harvesting, waste and water management, protecting slopes and green spaces", "marks": 5}, {"point": "Materials and culture: local, low-carbon materials (rammed earth, stone, timber, bamboo, CSEB), lessons from vernacular houses, adapting traditional architecture to modern needs, seismic safety", "marks": 4}, {"point": "Social/ economic aspects and conclusion: lower running costs, healthy indoor environment, local jobs and crafts; examples", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Architecture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2020-case1', 3, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
You have been hired as an architect to carry out the design and drawings for a building to be constructed in the Jungzhina LAP under Thimphu Thromde. The plot falls under UV-2 precinct and measures 35m x 25m as shown in the figure (road along the east side; north is up).

Development Control Regulation for Jungzhina LAP:
Table 1 (plot area in sq. m - maximum plot coverage - setbacks - maximum height):
1. UV-1 Urban Village Core: 1,000-2,500 - 50%; 2,501-5,000 - 45%; >5,000 - 40%. Setbacks: 2 m in the front, 3 & 5 m in the side, 3 or 5 m at the rear. Height: 6 floors.
2. UV-2 (MD) Urban Village Periphery: 371.6-1,000 - 40%; 1,001-2,500 - 45%; >2,500 - 50%. Setbacks: 3 m on three sides and 5 m on the side accommodating the septic tank. Height: 5 floors.
3. UV-2 Sub Category I, Urban Village Periphery Sub-I: 371.6-1,000 - 40%; 1,001-2,500 - 45%; >2,500 - 50%. Setbacks: 3 m on three sides and 5 m on the side accommodating the septic tank. Height: 4 floors.
4. UH Urban Hub: >371.6 - 60%. Setbacks: 3 m on three sides and 5 m on the side accommodating the septic tank. Height: 3 + mezzanine or 4 without mezzanine.
5. WS Workshop Precinct: >371.6 - 60%. Setbacks: as for UH. Height: 3 + mezzanine.
6. I Institutional: >1,000 - 30%. Setbacks: as for UH. Height: 6 floors.
7. H Heritage Precincts: as per the guideline of Heritage Precinct.

Table 2 - UV-2 (MD) Urban Village Periphery (also UV-2 Sub-Category I and II):
Uses permissible (Medium Density Mixed Use Precinct): Apartments and group housing are permitted. Residential, local level retail shops and services, household economic activity and cottage industries not involving use of, or installation of, total machinery driven by more than 10 kW power and which do not create noise, vibrations, fumes, dust, etc. only in independent dwelling units (not in tenement dwellings or flats). Commercial uses like local level retail shops with or internet browsing centre, fast food outlets, canteens, snack bars will be permitted only on the ground floor or maximum of two floors interconnected with the ground floor. Educational institutional buildings, daycare centers, dispensaries, clinics, public facilities and utilities, local community halls and service apartments and TCB standard hotels with boarding and lodging are allowed. Bars, discotheque, pool rooms and any other night time recreational centers and activities contradicting with residential uses would not be permitted. 2% extra coverage may be permitted if lift is provided for G+4 building.
Special conditions and restrictions: Resorts in a minimum of 2,500 sqm plot may be permitted. Sports complexes and public utility facilities in a minimum plot area of 4,000 sqm. Cinema halls may be permitted in a minimum plot size of 1,000 sqm. Side and rear setback spaces, below natural ground level or abutting high natural slope, where there is no adjacent neighbors, spaces may be developed for public amenities or storage facilities only; this shall not come into the calculation of coverage. Entry porch may be allowed but it should not compromise the adequacy of parking and it will not be included in the coverage. Basement construction will be permitted subject to the following conditions: (1) parking fulfillment subject to design check and site visit; dead space may be used for low income housing or storage subject to lighting, ventilation and safety fulfillment as per BBR; (2) to bring the habitable space to natural ground or road level, for this case it may be used for low income housing or storage subject to lighting, ventilation and safety fulfillment as per BBR. Parking slab may be allowed subject to site condition and site visit; no structures shall be erected on parking slab; parking slab may extend from the building to the plot boundary to facilitate parking only; spaces beneath the parking slab may be used for storage, commercial and habitable space provided it fulfills the BBR requirements.

Referring to the tables above (Table 1 and Table 2), design a building which best suits the land use and regulations applied for the particular area. Provide the following details as part of your designing process: (i) a brief write-up on the concept (100-200 words); (ii) sketches to support the concept; (iii) basic drawings - site plan clearly showing the site and building dimensions, floor plans, sections (minimum 2) and elevations (minimum 4); (iv) descriptions of any other features. (50 marks)', 'A full answer is a set of drawings with notes. An example scheme:
Regulations: plot 35 m x 25 m = 875 m2, in the UV-2 (MD) band 371.6-1,000 m2. Maximum coverage 40% = 350 m2 (42% = 367.5 m2 if a lift is provided for a G+4 building). Setbacks: 3 m on three sides and 5 m on the side with the septic tank. Maximum height 5 floors (G+4). With the road along the east side, keep 3 m to the east (road), north and west and 5 m on the south side for the septic tank: the buildable zone is 19 m x 27 m, but the footprint is limited to about 350 m2, e.g. 14 m x 25 m (or an L-shape) placed against the north setback to leave the south open for sun and parking. Maximum total floor area about 5 x 350 = 1,750 m2.
(i) Concept: a medium-density mixed-use apartment block suited to the residential character of Jungzhina - local shops (grocery, pharmacy, cafe) on the ground floor facing the road, and family apartments above (e.g. two 3-bedroom flats per floor on the first to fourth floors). The long facades face south and north to capture winter sun in the living rooms; services, stair and lift sit on the north side as a buffer. The form follows traditional Bhutanese architecture - a white masonry base, timber rabsel on the upper floors, cornice bands and a pitched, ventilated roof - so that it fits the valley and the Dechen Phodrang setting, while using modern construction.
(ii) Sketches: zoning diagram (commercial/ public at ground level near the road, private above), massing with the roof, sun path and wind, access and parking.
(iii) Drawings: site plan showing the 35 x 25 m plot, setbacks, the building footprint with dimensions, the entry from the east road, parking on the south/ east side, septic tank and soak pit in the 5 m setback, drains and landscaping; floor plans of the ground floor (shops, entrance lobby, stair and lift, parking/ porch) and a typical floor (apartments with living, kitchen, bedrooms, toilets, balconies/ rabsel); two sections (through the stair and through the apartments) with floor levels (about 3 m floor to floor) and roof; four elevations showing the traditional elements.
(iv) Other features: required parking spaces; a lift for G+4 and barrier-free access to the ground floor; fire safety (stair, extinguishers); RCC frame designed for seismic zone loads; insulation and double glazing; solar water heaters; rainwater harvesting and storm-water drainage; waste collection point; landscaping with trees and play space in the setbacks.', null, '[{"point": "Regulation analysis shown: plot 35 x 25 = 875 m2 -> UV-2 (MD) band 371.6-1,000 m2: coverage 40% = 350 m2 (42% = 367.5 m2 with a lift for G+4), setbacks 3 m on three sides and 5 m on the septic-tank side, maximum 5 floors; permissible use chosen (e.g. apartments with local retail on the ground floor)", "marks": 10}, {"point": "(i) Concept write-up (100-200 words): clear idea, use, response to site (slope, sun, road on the east, views), traditional Bhutanese architecture and sustainability", "marks": 8}, {"point": "(ii) Concept sketches: zoning, massing, sun and wind, circulation", "marks": 6}, {"point": "(iii) Site plan with plot and building dimensions, setbacks, road access, parking, septic tank/ services; floor plans with dimensions, rooms, stairs/ lift, fire escape", "marks": 12}, {"point": "(iii) At least two sections and four elevations, with levels, roof form and traditional elements (rabsel, cornice, painted bands)", "marks": 8}, {"point": "(iv) Other features: parking, landscaping, rainwater harvesting, energy efficiency, accessibility, materials, structure (seismic)", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 50,
    5400, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show.", "Plot read as UV-2 (MD) (5 floors); an expert should check this reading of the precinct."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "source": {"title": "BCSE 2020 Main Examination, Technical Paper III, Architecture", "year": 2020, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2020-case2', 1, null, null, (select id from public.specialisations where code = 'architecture'), '/papers/me/tech3-arch-2020-site.png')
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2020 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 30.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 12.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 7.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In building measurement, carpet area means', null, 'Carpet area is the usable (carpetable) floor area; built-up/ plinth area includes the walls.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the area covered by the roof projection', false, 1), ('B', 'the floor area including the thickness of all walls', false, 2), ('C', 'the usable floor area inside the rooms, excluding the thickness of the walls', true, 3), ('D', 'the area of the whole plot', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the northern hemisphere, a horizontal overhang (chhajja) is most effective at shading windows that face', null, 'The sun is high in the south at midday, so a horizontal overhang shades south windows; low east/ west sun needs vertical fins or screens.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'west', false, 1), ('B', 'north', false, 2), ('C', 'east', false, 3), ('D', 'south', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the northern hemisphere, the sun''s altitude at noon is highest on about', null, 'The summer solstice (about 21 June) has the highest noon sun; the winter solstice (about 22 December) the lowest.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '22 December', false, 1), ('B', '23 September', false, 2), ('C', '21 March', false, 3), ('D', '21 June', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Roofs of traditional Bhutanese houses were commonly covered with', null, 'Split timber shingles weighted with stones were the traditional roofing before CGI sheets.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'wooden shingles held down with stones', true, 1), ('B', 'glass sheets', false, 2), ('C', 'reinforced concrete slabs', false, 3), ('D', 'clay tiles fixed with cement mortar', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A building on a 500 m² plot has a total floor area of 1,000 m² on all its floors. Its floor area ratio (FAR) is', null, 'FAR = total floor area / plot area = 1,000 / 500 = 2.0.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.5', false, 1), ('B', '1.0', false, 2), ('C', '2.0', true, 3), ('D', '5.0', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In building regulations, a ''setback'' is', null, 'Setbacks keep open space round a building for light, ventilation, access, privacy and fire safety.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the depth of the foundation', false, 1), ('B', 'the minimum open distance to be kept between the building and the plot boundary', true, 2), ('C', 'the height of the plinth above the road', false, 3), ('D', 'the width of the road in front of the plot', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a traditional Bhutanese farmhouse, the open space between the top floor and the roof is mainly used for', null, 'The ventilated attic under the raised roof is used to dry and store fodder, grain, chillies and other produce.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'drying and storing hay, grain and other produce', true, 1), ('B', 'the kitchen', false, 2), ('C', 'the altar room', false, 3), ('D', 'keeping cattle', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer both parts:

a) Write down two salient features of Roman urban planning and describe them briefly. (2.5 marks)', 'a) (1) Grid-iron (orthogonal) plan derived from the Roman military camp (castrum): streets cross at right angles, dividing the town into regular blocks (insulae). (2) Two main streets - the cardo running north-south and the decumanus running east-west - cross at the centre, where the forum (main public square) stands with the basilica, temples and other public buildings. Other features: defensive walls with gates at the ends of the main streets, and public infrastructure such as aqueducts, sewers, paved roads, baths and amphitheatres.', null, '[{"point": "Any two, described: grid-iron plan from the military camp (castrum); two main streets - cardo (north-south) and decumanus (east-west) - crossing at the forum; forum and public buildings at the centre (basilica, temples, baths, amphitheatre); city walls and gates; infrastructure (aqueducts, sewers, paved roads)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Part b replaces the paper''s matching of Dzongkha floor names (Barthok, Taenthok, Gagona, Yotoka, Wothok), which Claude could not confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-arch2020-s3', 1, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer both parts:

b) Describe how the different floors of a traditional Bhutanese farmhouse are used, from the ground floor to the attic. (2.5 marks)', 'b) Ground floor: traditionally used to keep cattle and other animals and to store tools, fodder and firewood; it has few, small openings. Upper (living) floor or floors: the kitchen with the hearth, family sitting and sleeping rooms, and the choesham (altar room) in the most important position; the rabsel (projecting timber window) is on the front of this floor. Attic: the open, airy space between the top floor and the raised roof, used for drying and storing hay, grain, chillies and other produce; the gap under the roof ventilates it.', null, '[{"point": "Ground floor: animals (cattle), storage of tools, fodder and firewood; upper (living) floor: kitchen with hearth, sleeping/ sitting rooms and the choesham (altar room) in the best position, rabsel on the front; attic: open, ventilated space under the raised roof for drying and storing hay, grain and produce", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Part b replaces the paper''s matching of Dzongkha floor names (Barthok, Taenthok, Gagona, Yotoka, Wothok), which Claude could not confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2020, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, 'me-technical-3-arch2020-s3', 2, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
commit;

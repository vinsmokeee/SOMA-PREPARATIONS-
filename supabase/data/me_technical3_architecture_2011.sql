-- ME Paper III (Technical, Architecture): BCSE 2011, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'architecture', 'Architecture' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'architecture') is null then raise exception 'unknown specialisation architecture'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a typical Greek order, the top of an order which includes the architrave, frieze, and cornice is known as', null, 'The entablature is the horizontal upper part of a classical order, resting on the columns: architrave (bottom), frieze and cornice (top).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Architecture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Capital', false, 1), ('B', 'Entablature', true, 2), ('C', 'Pediment', false, 3), ('D', 'Shaft', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A series of arches is known as', null, 'An arcade is a series of arches carried on columns or piers; a colonnade is a row of columns carrying an entablature.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Architecture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Arcade', true, 1), ('B', 'Colonnade', false, 2), ('C', 'Architrave', false, 3), ('D', 'Archivolt', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A typical Roman arch is often made up of small stones called voussoir and a large central stone called', null, 'The keystone is the central, topmost wedge-shaped voussoir that locks the other voussoirs of the arch in place.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Architecture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Keystone', true, 1), ('B', 'Through-stone', false, 2), ('C', 'Arch-stone', false, 3), ('D', 'Dry-stone', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The two construction materials that were predominantly used during the Industrial Revolution were', null, 'Industrially produced iron (cast and wrought) and sheet glass made new buildings such as the Crystal Palace (1851) possible.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Architecture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Timber and sun baked bricks', false, 1), ('B', 'Glass and wrought iron', true, 2), ('C', 'Wrought iron and stone', false, 3), ('D', 'Timber and stone', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Spanish architect known to avoid straight lines and flat surfaces in his designs is', null, 'Antoni Gaudi of Barcelona (Sagrada Familia, Casa Mila, Casa Batllo) used flowing curves and avoided straight lines and flat surfaces.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Architecture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Antoni Gaudi', true, 1), ('B', 'Norman Foster', false, 2), ('C', 'Frank Lloyd Wright', false, 3), ('D', 'Le Corbusier', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A Buddhist monument laid out in the form of a giant tantric Buddhist mandala is', null, 'Borobudur in Java (9th century) is built as a three-dimensional mandala of square terraces topped by circular terraces and stupas.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Architecture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mahabodhi temple', false, 1), ('B', 'Horyuji temple', false, 2), ('C', 'Sanchi Stupa', false, 3), ('D', 'Borobudur', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the sketch below, the use of several slivers of stone or small pebbles to fill in the gaps between rubble masonry stone work is called', null, 'Galleting is pressing small stone chips (gallets) or pebbles into the mortar joints of rubble masonry to fill gaps and strengthen the joints.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Architecture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), '/papers/me/tech3-architecture-2011-galleting.png')
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Diaper', false, 1), ('B', 'Trellis', false, 2), ('C', 'Galleting', true, 3), ('D', 'Mosaic', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A series of horizontal timbers spanning the space between walls and supporting a floor or a ceiling is called', null, 'Joists are the closely spaced horizontal timbers spanning between walls or beams that carry the floor boards or ceiling.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Architecture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Posts', false, 1), ('B', 'Joists', true, 2), ('C', 'Rafters', false, 3), ('D', 'Studs', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Brickwork infill panel set in a timber frame is known as', null, 'Brick nogging is brickwork used to fill the spaces between the studs of a timber frame.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Architecture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Stucco', false, 1), ('B', 'Wattle-and-daub', false, 2), ('C', 'Lattice', false, 3), ('D', 'Nogging', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT an objective of seasoning the timber?', null, 'Seasoning reduces moisture: it lowers shrinkage, warping and weight and raises strength and durability, but it cannot remove natural defects such as knots.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Architecture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Reduction in shrinkage and warping', false, 1), ('B', 'Reduction of weight', false, 2), ('C', 'Reduction of natural defects in timber', true, 3), ('D', 'Increase in strength and durability', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The drawback of electric seasoning of timber is', null, 'In electric (high-frequency) seasoning the rapid internal heating and drying can make the timber split; it is also costly.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Architecture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cracks', false, 1), ('B', 'Reduces strength', false, 2), ('C', 'Splitting', true, 3), ('D', 'Checks', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'After addition of cement, the gauged mortar should be used within', null, 'Gauged (cement-lime) mortar begins to set once cement is added, so it should be used within about 1-2 hours; the other times are far too short or long.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Architecture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '24 hours', false, 1), ('B', '1 - 2 hours', true, 2), ('C', '8 - 10 hours', false, 3), ('D', '10 minutes', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Higher water cement ratio in concrete results in', null, 'More water makes the mix more workable (flowing) but weaker, with more bleeding and shrinkage.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Architecture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Poor workable mix', false, 1), ('B', 'Less bleeding', false, 2), ('C', 'Stronger mix', false, 3), ('D', 'Better workable mix', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A steel beam supporting loads from the floor slabs as well as from wall is termed as', null, 'A spandrel beam runs along the outer edge of a floor and carries both the floor slab load and the external wall above it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Architecture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Header beam', false, 1), ('B', 'Spandrel beam', true, 2), ('C', 'Lintel beam', false, 3), ('D', 'Stringer beam', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Some of the structural members when subjected to long time sustained loads deform progressively with time at elevated temperatures. This phenomenon is called', null, 'Creep is the slow, continuing deformation of a material under a sustained load, which increases at higher temperatures.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Architecture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fracture', false, 1), ('B', 'Fatigue', false, 2), ('C', 'Crack', false, 3), ('D', 'Creep', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When a retaining wall moves away from the back-fill, the pressure exerted on the wall is termed as', null, 'When the wall moves away from the soil, the soil expands and exerts the minimum (active) earth pressure; moving into the soil mobilises passive pressure.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Architecture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Pore pressure', false, 1), ('B', 'Passive earth pressure', false, 2), ('C', 'Active earth pressure', true, 3), ('D', 'Swelling pressure', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following architectural element is not permissible in a contemporary Bhutanese house?', null, 'The sertog (gilded roof pinnacle) is reserved for dzongs, lhakhangs and other religious buildings; dung (beam), horzhu (bracket) and bogh (corbel/ cantilevered element) are ordinary house elements.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Architecture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Horzhu', false, 1), ('B', 'Bogh', false, 2), ('C', 'Sertog', true, 3), ('D', 'Dung', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '1 meter is equivalent to', null, '1 foot = 0.3048 m, so 1 m = 1 / 0.3048 = 3.281 feet.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Architecture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3.281 feet', true, 1), ('B', '328.1 feet', false, 2), ('C', '32.81 feet', false, 3), ('D', '0.3281 feet', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Design and construction practices that significantly promote energy efficiency and renewable energy, conserve materials and resources and promote indoor environmental quality is called', null, 'Green building is design and construction that saves energy and water, uses renewable energy and resources carefully and gives good indoor environmental quality.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Architecture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Green building', true, 1), ('B', 'Modern building', false, 2), ('C', 'Traditional building', false, 3), ('D', 'Good building', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on passive design. Support your answers with sketches.

a) What is passive design? (2 marks)', 'a) Passive design is designing a building so that its siting, orientation, shape, layout, envelope (walls, roof, insulation, glazing) and openings use the local climate - sun, wind, daylight and thermal mass - to keep it warm, cool, well lit and ventilated, with little or no use of mechanical heating, cooling or artificial lighting and therefore little energy.', null, '[{"point": "Designing a building to use the natural climate - sun, wind, daylight, thermal mass - through siting, orientation, form, envelope and openings to give comfort (heating, cooling, lighting, ventilation) with little or no mechanical systems or energy", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Architecture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2011-s31', 1, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'S31a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S31a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S31a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S31a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S31a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on passive design. Support your answers with sketches.

b) Describe, with sketches, three passive design strategies. (3 marks)', 'b) Strategies (each shown with a simple section or plan sketch):
1. Orientation and solar gain: long axis east-west, main living rooms and larger windows facing south (in Bhutan) to collect low winter sun; sketch the sun path and sun rays entering.
2. Shading: roof overhangs or horizontal shades sized so that the high summer sun is blocked and the low winter sun enters; sketch the sun angles.
3. Thermal mass and insulation: thick stone or rammed earth walls and floors store daytime heat and release it at night, with an insulated roof and double glazing to cut heat loss.
Other accepted strategies: cross-ventilation and stack ventilation, daylighting with clerestories, trombe walls or sunspaces, compact form and windbreaks.', null, '[{"point": "Any three with sketches, 1 each: orientation and glazing towards the south (in Bhutan) for winter sun; overhangs/ shading sized to block high summer sun and admit low winter sun; thermal mass (stone, rammed earth walls) and insulation; cross and stack ventilation; daylighting (clerestories, light shelves); trombe wall/ sunspace; compact form and windbreaks", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Architecture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2011-s31', 2, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'S31b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S31b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S31b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S31b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S31b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Bhutanese architecture. Support your descriptions with sketches.

a) List the salient features of Bhutanese architecture. (2 marks)', 'a) Salient features: battered (tapering) rammed earth or stone walls; a timber upper storey with rabsel (projecting bay windows) and traditional windows (payab, geykar); timber cornices and bracketing (bogh, horzhu); a raised, pitched roof with an open attic floor (jabtho) once covered with wooden shingles weighted with stones; the kachen (column), zhu (bracket capital) and dung (beam) system; the khemar (red band) on religious buildings; painted motifs and symbolic colours; joinery without nails, built by master builders (zopon) without drawings.', null, '[{"point": "A list of main features (at least four): thick tapering (battered) rammed earth or stone walls; timber upper storeys with rabsel (projecting bay windows) and traditional windows (payab, geykar); multi-tiered cornices of timber (bogh, cantilevered elements); pitched roof with open attic (jabtho) and shingles/ wooden planks held by stones; kachen (column) and zhu (bracket capital) and dung (beam); khemar (red band) on religious buildings; painted motifs and colours; built without nails or drawings by zopon", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Architecture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2011-s32', 1, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'S32a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S32a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S32a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S32a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S32a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Bhutanese architecture. Support your descriptions with sketches.

b) Describe them briefly. (3 marks)', 'b) Description (with sketches of an elevation and a section of a farmhouse):
1. Walls: thick rammed earth or stone walls that taper inwards as they rise, giving stability on slopes and in earthquakes and storing heat.
2. Rabsel and windows: projecting timber bay windows on the upper floor, the most decorated part of the facade, letting in light and showing status; window frames have a trefoil-shaped head.
3. Timber frame: columns (kachen) with carved capitals (zhu) carry the beams (dung); timber pieces are joined without nails, so they can flex.
4. Roof: a lightly pitched roof raised on posts above the top floor, leaving an open, airy space to dry chillies, fodder and grain; traditionally shingles held by stones, now CGI sheets.
5. Decoration: painted cornices, auspicious symbols and colours that carry religious meaning; the khemar marks dzongs and lhakhangs.', null, '[{"point": "Brief description with sketches of the listed features: function, material and position (e.g. battered walls for stability, rabsel for light and status, raised roof and attic for drying and storage, timber joinery without nails, colour and motifs with symbolic meaning)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Architecture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2011-s32', 2, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'S32b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S32b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S32b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S32b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S32b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'If you are to promote green building in Bhutan, do you think that this would require compromising Bhutanese architectural features that are currently mandatory while constructing a building in Bhutan?

a) State your view and give reasons. (2 marks)', 'a) My view: promoting green building does not need a major compromise of the mandatory Bhutanese features, because traditional Bhutanese architecture is itself largely climate-responsive and built from local, low-energy materials. Only some details may need careful adaptation (for example window sizes and glazing, the amount of timber used, insulation of thin infill walls).', null, '[{"point": "A clear position (usually: no major compromise is needed, as traditional architecture is largely climate-responsive and uses local materials; some features such as small windows or large timber use may need adaptation) with reasons", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Architecture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2011-s33', 1, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'S33a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S33a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S33a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S33a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S33a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'If you are to promote green building in Bhutan, do you think that this would require compromising Bhutanese architectural features that are currently mandatory while constructing a building in Bhutan?

b) Explain, with examples and sketches, how green building principles and the mandatory traditional features can be combined. (3 marks)', 'b) Combining them:
1. Rabsel as a solar collector: the projecting bay window, placed on the south facade and double glazed, works as a sunspace that captures winter heat (sketch: section with sun rays into the rabsel).
2. Thick walls of stone or rammed earth act as thermal mass; adding insulation inside or using insulated timber panels for the upper storey reduces heat loss.
3. The raised roof with an open attic is a ventilated buffer that keeps rooms cool in summer; the roof can carry solar water heaters or PV and collect rainwater (sketch: section through the jabtho).
4. Wide roof overhangs and cornices shade walls and windows from high summer sun.
5. Local and recycled materials (stone, earth, sustainably sourced timber, bamboo) have low embodied energy and support local craftsmen.
Where a rule conflicts with performance (for example maximum window sizes), the guidelines can be interpreted to allow better glazing and insulation while keeping the traditional appearance.', null, '[{"point": "Examples with sketches, any three: rabsel used as a solar sunspace/ double-glazed bay facing south; thick walls as thermal mass with insulation; raised roof and attic as a ventilated buffer, roof for solar panels/ rainwater harvesting; local materials (stone, rammed earth, timber from sustainable sources, low-carbon materials); overhangs of the roof for shading; traditional windows with double glazing; possible adaptations where features conflict (e.g. glazing area, timber quantity)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Architecture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2011-s33', 2, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'S33b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S33b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S33b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S33b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S33b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
The damages brought about by the recent earthquakes in Bhutan have raised many questions on the earthquake resistance of traditional Bhutanese buildings. There is a possibility that many Bhutanese might resort to either building their homes with R.C.C framed structure or opt for single floor houses using light frame structure. These risk mitigation measures in the field of construction would eventually contribute towards changing the overall architectural landscape in Bhutan. Architecture is one of the tangible aspects of Bhutanese culture.

1. What are your views and recommendations regarding this situation, in which risk mitigation (R.C.C framed structures or single-floor light frame houses) may change the overall architectural landscape in Bhutan? (25 marks)', 'Views:
1. The recent earthquakes (Mongar, 21 September 2009, M6.1, and the Sikkim earthquake of 18 September 2011, M6.9) damaged thousands of rural houses. Most damage was to non-engineered, owner- or artisan-built stone masonry and rammed earth houses: poorly bonded rubble walls without through-stones, weak mud mortar, no horizontal bands, poor corner connections, heavy roofs and floors not tied to the walls, large openings near corners and ageing, poorly maintained buildings. The problem is often the workmanship and detailing, not the traditional system itself.
2. A shift to R.C.C frames is safe only if they are designed and built properly. Poorly built R.C.C buildings (weak concrete, soft storeys, poor detailing) can be more dangerous than masonry. R.C.C is also costly, depends on imported cement and steel, has high embodied energy and, if done without care, produces anonymous concrete boxes. Single-floor light frame houses are safer, but use more land and may not suit the cold climate or the traditional way of life.
3. If people abandon traditional construction, Bhutan will lose the unique character of its villages and the skills of its zopons and masons, which are part of its cultural identity and of Gross National Happiness.
Recommendations:
1. Prepare and enforce simple seismic guidelines for traditional stone and rammed earth houses (horizontal timber or R.C bands at plinth, lintel and roof levels, through-stones, corner stitching, limits on openings and height, light roofs tied to the walls).
2. Retrofit existing traditional buildings and repair damaged ones with these measures.
3. Train zopons, masons and carpenters and certify them; give engineers training on traditional systems.
4. Where R.C.C is used, require engineering design and inspection and keep the traditional appearance (proportions, rabsel, roof, colours).
5. Develop and test hybrid systems (confined masonry, timber-laced masonry) and pilot houses; give subsidies and awareness programmes so that safe construction is affordable.', null, '[{"point": "Views on the causes: damage mostly to non-engineered rural stone/ rammed earth houses - poor workmanship, no bands, weak corners and wall-floor connections, heavy roofs, poor mortar, ageing buildings; traditional buildings can be safe if built well", "marks": 7}, {"point": "Views on RCC/ light frame: RCC is safe only if engineered (poor RCC is dangerous - soft storeys), costly, high embodied carbon, needs cement and skills, alien to the landscape; light frames are safe but may lose identity, comfort and durability", "marks": 6}, {"point": "Effect on the landscape and culture: loss of traditional character, uniform concrete boxes, loss of crafts and zopons; tension between safety and identity", "marks": 4}, {"point": "Recommendations: seismic codes and guidelines for traditional buildings; retrofitting (timber/ RC bands, through-stones, corner reinforcement, light roof ties); training of zopons and masons; engineered RCC with traditional facades and proportions; hybrid systems; research and pilot houses; subsidies, inspection and awareness", "marks": 8}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Earthquake facts (2009 Mongar M6.1 and 18 September 2011 Sikkim M6.9 earthquakes; damage to thousands of rural houses) are given in general terms: an architect should check them. Either view earns full marks if well argued."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Architecture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2011-case1', 1, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 15.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 6.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
The damages brought about by the recent earthquakes in Bhutan have raised many questions on the earthquake resistance of traditional Bhutanese buildings. There is a possibility that many Bhutanese might resort to either building their homes with R.C.C framed structure or opt for single floor houses using light frame structure. These risk mitigation measures in the field of construction would eventually contribute towards changing the overall architectural landscape in Bhutan. Architecture is one of the tangible aspects of Bhutanese culture.

2. For a country that values and promotes culture as one of the guiding principles of development, how would you recommend continuing to promote traditional Bhutanese construction techniques and local materials in light of the earthquake risks in Bhutan? (25 marks)', 'Recommendations:
1. Make traditional techniques safer rather than abandon them: develop earthquake-resistant details for rammed earth and stone masonry - timber or reinforced concrete bands at plinth, sill, lintel and roof levels; through-stones and good bonding; corner and junction reinforcement (timber or steel stitches); limits on wall height, length and openings; stabilised earth and better mortar; buttresses; light roofs and floors properly tied to the walls; timber-laced or confined masonry.
2. Put them into the rules: include traditional construction in the national building codes and guidelines with simple, engineered design guidance, so that a well-built traditional house is approved and supported.
3. Train people: train and certify zopons, masons and carpenters in the improved methods; include traditional construction in the courses of engineering and architecture colleges.
4. Research and demonstration: test rammed earth and stone walls with research institutions and international partners, document traditional knowledge, and build demonstration houses and public buildings (schools, offices, lhakhangs) as models.
5. Incentives and supply: give subsidies, soft loans and timber allotments for safe traditional houses and make good materials (stabilisers, treated timber) available.
6. Awareness: show communities that well-built traditional houses performed better than poor ones, and explain the cultural and environmental value.
Why: local materials are low-carbon, cheap, suited to the cold climate and available in villages; traditional construction keeps crafts alive and keeps Bhutan''s unique cultural landscape, which supports tourism and Gross National Happiness.', null, '[{"point": "Improve traditional techniques: earthquake-resistant rammed earth and stone masonry details - bands/ ring beams, through-stones, corner reinforcement, buttressing, limited height and openings, good mortar (cement-stabilised earth), light roofs tied down; timber-laced/ confined masonry", "marks": 9}, {"point": "Policy and regulation: include traditional systems in building codes with engineered guidance; incentives, subsidies and timber/ material supply; quality control and inspection; use in public buildings as models", "marks": 6}, {"point": "Skills, research and awareness: train and certify zopons and masons, research with CST/ engineering colleges and international partners, testing, documentation, demonstration houses, awareness campaigns", "marks": 6}, {"point": "Cultural argument: local materials are low-carbon, climate-suited and part of identity and GNH; keeping crafts alive; with sketches/ examples", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Earthquake facts (2009 Mongar M6.1 and 18 September 2011 Sikkim M6.9 earthquakes; damage to thousands of rural houses) are given in general terms: an architect should check them. Either view earns full marks if well argued."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Architecture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2011-case1', 2, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 15.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 6.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Mr. Dorji and his wife Mrs. Dema live in Thimphu with their 10 year old daughter and a 6 year old son. They have recently bought a plot of land measuring 50 m x 25 m near Namseling in Thimphu. This plot is located 50 m above the main highway and it already has a comfortable access way from the main highway.
The couple wants to build a duplex house on this plot of land, so that in future both the children can inherit a house of their own from their parents. For the time being, Mr. Dorji wants one part of the duplex to be their residence and the other to be leased out so that the income from the rent can help them pay off their mortgage. Since the family has several relatives staying with them for short durations, they have specifically asked you to include a guest room in addition to the bedrooms for the parents and each of the children. Furthermore, as the couple wants to engage their children in outdoor activities, they want you to be creative about designing the outdoor spaces in addition to including parking and gardening spaces.

1. Describe how you would approach this project to meet the client''s objectives. (10 marks)', 'Approach:
1. Brief: meet the family to understand their needs now and in future - two independent, equal units that the children can later inherit; one unit for the family and one to rent; bedrooms for the parents and each child plus a guest room; creative outdoor spaces for the children; parking and gardening; budget and mortgage.
2. Site study: survey the 50 m x 25 m plot - contours and slope (it is 50 m above the highway), the existing access way, orientation and sun path, views over the Thimphu valley, winds, soil and drainage, existing trees and services (water, power, sewer).
3. Rules: check the Thimphu structure plan and development control regulations for setbacks, site coverage, height and number of floors, and the traditional architecture guidelines.
4. Design process: prepare zoning diagrams and two or three options, discuss them with the client, then develop the chosen scheme, estimate costs and obtain approval.', null, '[{"point": "Brief and client study: needs of the family now and in future (two independent units, rentable unit, guest room, bedrooms for parents and each child, outdoor play, parking, garden); budget, mortgage and phasing", "marks": 4}, {"point": "Site analysis: slope (plot 50 m above the highway), access way, orientation and sun path, views, wind, soil, drainage, utilities, vegetation; Thimphu rules (setbacks, coverage, height, traditional architecture guidelines)", "marks": 4}, {"point": "Process: zoning and options, discussion with the client, approvals, design development, cost control", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["A design question: mark the approach, concepts and drawings for meeting the brief (two separate units, guest room, outdoor spaces, parking, gardening, slope, orientation); many solutions are valid."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Architecture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2011-case2', 1, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Mr. Dorji and his wife Mrs. Dema live in Thimphu with their 10 year old daughter and a 6 year old son. They have recently bought a plot of land measuring 50 m x 25 m near Namseling in Thimphu. This plot is located 50 m above the main highway and it already has a comfortable access way from the main highway.
The couple wants to build a duplex house on this plot of land, so that in future both the children can inherit a house of their own from their parents. For the time being, Mr. Dorji wants one part of the duplex to be their residence and the other to be leased out so that the income from the rent can help them pay off their mortgage. Since the family has several relatives staying with them for short durations, they have specifically asked you to include a guest room in addition to the bedrooms for the parents and each of the children. Furthermore, as the couple wants to engage their children in outdoor activities, they want you to be creative about designing the outdoor spaces in addition to including parking and gardening spaces.

2. Propose design concepts and describe why you have arrived at them. (15 marks)', 'Concepts and reasons:
1. Two equal, independent units: a side-by-side (semi-detached) duplex with a shared central wall, each unit with its own entrance, parking and garden, so that the rented unit gives privacy to both households now and each child can inherit an equal house later. A sound-insulated party wall separates them.
2. Working with the slope: the building is placed along the contours on a cut-and-fill terrace near the access way to limit excavation; the plot is stepped into terraces, which also suits Bhutanese hillside tradition.
3. Orientation: long axis east-west, so living rooms, the children''s rooms and the master bedroom face south for winter sun and valley views; kitchen, stairs and bathrooms are on the north side as a buffer.
4. Planning of each unit: ground floor - entrance, living-dining, kitchen, guest room with a bathroom near the entrance so guests are independent; first floor - master bedroom with bathroom, two children''s bedrooms, a family bathroom and a small study.
5. Outdoor spaces: terraced gardens - a safe lawn and play terrace for the children, a kitchen garden on a sunny terrace, a sitting deck, and paths that link the terraces; parking at the top of the access way, away from the play areas.
6. Sustainability and identity: passive solar design (rabsel facing south), thick insulated walls, local stone and timber, rainwater harvesting and solar water heating, in a traditional Bhutanese form that meets the guidelines.', null, '[{"point": "Concept for the duplex: two mirror-image or side-by-side units with separate entrances, privacy and equal value; each unit can be inherited; sound separation", "marks": 4}, {"point": "Planning concept: house placed along the contours, long axis east-west, living rooms and bedrooms facing south for sun and views; guest room with its own bath near the entrance; flexible spaces", "marks": 4}, {"point": "Outdoor concept: terraced landscape - play terrace, lawn, kitchen garden, sitting areas; safe from parking and the slope; parking near the access way", "marks": 4}, {"point": "Sustainability and identity: passive solar design, local materials, rainwater harvesting, traditional Bhutanese architectural character; reasons linked to the brief", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["A design question: mark the approach, concepts and drawings for meeting the brief (two separate units, guest room, outdoor spaces, parking, gardening, slope, orientation); many solutions are valid."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Architecture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2011-case2', 2, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
Mr. Dorji and his wife Mrs. Dema live in Thimphu with their 10 year old daughter and a 6 year old son. They have recently bought a plot of land measuring 50 m x 25 m near Namseling in Thimphu. This plot is located 50 m above the main highway and it already has a comfortable access way from the main highway.
The couple wants to build a duplex house on this plot of land, so that in future both the children can inherit a house of their own from their parents. For the time being, Mr. Dorji wants one part of the duplex to be their residence and the other to be leased out so that the income from the rent can help them pay off their mortgage. Since the family has several relatives staying with them for short durations, they have specifically asked you to include a guest room in addition to the bedrooms for the parents and each of the children. Furthermore, as the couple wants to engage their children in outdoor activities, they want you to be creative about designing the outdoor spaces in addition to including parking and gardening spaces.

3. Provide basic schematic design drawings: site layout with the necessary landscaping details, floor plans, elevations and sections. Do not forget to indicate the north direction. (25 marks)', 'Drawings expected (freehand to an approximate scale, with a north point on the site plan and plans):
1. Site layout (about 1:200): the 50 m x 25 m plot with setbacks; the access way from the highway entering on one side; the duplex placed on a terrace along the contours with the long side facing south; separate parking (two cars each) and entrances for the two units; terraced lawns and play area with a sandpit or swings, kitchen gardens, paths, steps, retaining walls, trees and a rainwater tank; north point and contours.
2. Floor plans (about 1:100): for each unit, ground floor - entrance porch, living-dining facing south, kitchen and store to the north, guest room with bathroom, stair; first floor - master bedroom with bathroom, daughter''s and son''s bedrooms, family bathroom, small study or family lounge; the party wall between the units; room names and dimensions.
3. Elevations (about 1:100): the south elevation showing both units, rabsel and windows, cornice and raised roof in Bhutanese style; one side elevation showing the slope.
4. Section (about 1:100): through the slope and one unit, showing the terraces, cut and fill, retaining walls, floor levels, the attic under the roof and the south sun angles.
(Marks for clear, labelled, consistent drawings that meet the brief.)', null, '[{"point": "Site layout: plot 50 m x 25 m with boundaries, setbacks, access way from the highway, contours/ terraces, both units, separate parking for each unit, play area, gardens, paths, trees, north point and scale", "marks": 8}, {"point": "Floor plans of both units: ground and first floors with living, dining, kitchen, guest room, master bedroom and two children''s bedrooms, bathrooms, stairs, separate entrances; labels and approximate dimensions", "marks": 8}, {"point": "Elevations: at least two (south and one side) in Bhutanese style - rabsel, windows, roof, cornice", "marks": 5}, {"point": "Sections: at least one through the slope and building showing floor levels, roof/ attic, cut and fill, terraces; clarity, labels and scale", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["A design question: mark the approach, concepts and drawings for meeting the brief (two separate units, guest room, outdoor spaces, parking, gardening, slope, orientation); many solutions are valid."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Architecture", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2011-case2', 3, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 15.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 6.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following building stones is a metamorphic rock?', null, 'Marble forms when limestone is metamorphosed by heat and pressure; granite and basalt are igneous and sandstone is sedimentary.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Basalt', false, 1), ('B', 'Sandstone', false, 2), ('C', 'Granite', false, 3), ('D', 'Marble', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In random rubble stone masonry, long stones laid across the full thickness of the wall to tie its two faces together are called', null, 'Through stones (bond stones) run through the wall from face to face and stop the two leaves separating - vital for earthquake resistance of stone walls; quoins are corner stones.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Coping stones', false, 1), ('B', 'Quoins', false, 2), ('C', 'Corbels', false, 3), ('D', 'Through stones (bond stones)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Rinpung Dzong is located in which Dzongkhag?', null, 'Rinpung Dzong (Paro Dzong), consecrated in 1646 by Zhabdrung Ngawang Namgyal, stands above the Paro Chhu with the Ta Dzong watchtower above it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Haa', false, 1), ('B', 'Wangdue Phodrang', false, 2), ('C', 'Paro', true, 3), ('D', 'Punakha', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Chorten Kora in Trashiyangtse is modelled on which stupa?', null, 'Chorten Kora (built in 1740) was modelled on the Boudhanath stupa of Kathmandu, known in Tibetan and Dzongkha as Jarung Khashor.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Boudhanath (Jarung Khashor) stupa in Kathmandu', true, 1), ('B', 'Sanchi stupa in India', false, 2), ('C', 'Borobudur in Indonesia', false, 3), ('D', 'Swayambhunath stupa in Kathmandu', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The vertical side members of a door or window frame are called', null, 'Jambs are the vertical sides of an opening or frame; the sill is the bottom member, a transom a horizontal bar dividing the frame and the lintel spans the top of the opening.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sills', false, 1), ('B', 'Jambs', true, 2), ('C', 'Transoms', false, 3), ('D', 'Lintels', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
commit;

-- ME Paper III (Technical, Architecture): BCSE 2012, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'architecture', 'Architecture' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'architecture') is null then raise exception 'unknown specialisation architecture'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'New forms and revolution in Roman architecture was made possible mainly by the invention and technology of', null, 'The Romans developed the round arch (and the vault and dome from it) together with Roman concrete, which allowed large spans such as the Pantheon.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Architecture", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'leaner engineered timber beams and columns', false, 1), ('B', 'the arch and concrete', true, 2), ('C', 'high bridge spans and metal bars', false, 3), ('D', 'thinner and taller buttress forms', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Farnsworth house by Mies van der Rohe is a famous architectural expression of the', null, 'The glass-and-steel Farnsworth House (1951) is a classic work of the International Style (Mies van der Rohe, ''less is more'').', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Architecture", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Environmental Style', false, 1), ('B', 'Metal Structural style', false, 2), ('C', 'Minimalistic Style', false, 3), ('D', 'International Style', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Cathedral of the Sagrada Familia in Barcelona was designed by the Architect', null, 'The Sagrada Familia in Barcelona is the masterpiece of Antoni Gaudí (work began in 1882).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Architecture", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Walter Gropius', false, 1), ('B', 'Alvar Aalto', false, 2), ('C', 'Antoni Gaudi', true, 3), ('D', 'Christopher Wren', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Rem Koolhaas, one of the most prominent contemporary architects, is famous for the design of', null, 'Rem Koolhaas and OMA designed the CCTV Headquarters in Beijing (completed 2012), with its looped ''bent'' form.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Architecture", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the Chinese Government Offices in Beijing', false, 1), ('B', 'the CCTV Headquarters in Beijing', true, 2), ('C', 'the CNN towers in Shanghai', false, 3), ('D', 'the CNN Headquarters in London', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Adobe walls are constructed with', null, 'Adobe is sun-dried mud brick (earth, water and often straw).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Architecture", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'mud bricks', true, 1), ('B', 'stone bricks', false, 2), ('C', 'lime bricks', false, 3), ('D', 'cement bricks', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Natural stone is', null, 'Natural stone has high compressive strength but low tensile strength.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Architecture", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ductile in compression', false, 1), ('B', 'weak in compression', false, 2), ('C', 'malleable in compression', false, 3), ('D', 'strong in compression', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Tensile Stress is present when a material', null, 'Tensile stress arises when a member is pulled, i.e. stretched or elongated.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Architecture", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Stretches or elongates', true, 1), ('B', 'Compresses or contracts', false, 2), ('C', 'Shortens', false, 3), ('D', 'Deforms in a perpendicular', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The average Shear Stress is calculated by', null, 'Average shear stress = shear force / area parallel to the force (τ = V/A).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Architecture", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'subtracting an internal force by an area parallel to that force', false, 1), ('B', 'dividing an internal force by an area parallel to that force', true, 2), ('C', 'multiplying an internal force by area', false, 3), ('D', 'adding an internal force with an area', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Dead Loads are normally exerted in a', null, 'Dead loads are the self-weight of the building and act vertically downwards (gravity).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Architecture", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'horizontal plane', false, 1), ('B', 'diagonal plane', false, 2), ('C', 'perpendicular plane', false, 3), ('D', 'vertical plane', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Strain is the term applied to', null, 'Strain is the deformation (change in length per unit length) produced when a load is applied.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Architecture", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'all of the above', false, 1), ('B', 'shortening of an object when malleable', false, 2), ('C', 'deformation (or change of shape) of an object when brittle and frozen', false, 3), ('D', 'deformation (or change of shape) of an object when a load is placed on it', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"Strength" is the mechanical property of a material that normally indicates the', null, 'Strength is the ability to resist load without failure; ultimate strength is the stress that just causes fracture.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Architecture", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'resistance to the load that will just cause fracture', true, 1), ('B', 'resistance to the load that will cause slippage', false, 2), ('C', 'resistance to the load that will cause malleability', false, 3), ('D', 'resistance to the ability to shorten along a plane', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'During earthquakes, a regular square shaped building performs', null, 'A compact, symmetrical square plan has no re-entrant corners, so it avoids the torsion and stress concentration of L-shaped plans.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Architecture", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'worse than a rectangular shaped building', false, 1), ('B', 'better than an L shaped building', true, 2), ('C', 'worse than a U-shaped building', false, 3), ('D', 'worse than an L-shaped building', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The R-value of a material is a measure of', null, 'The R-value is thermal resistance (m²K/W); the higher the R-value, the better the insulation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Architecture", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'thermal transmission', false, 1), ('B', 'thermal resistance', true, 2), ('C', 'strength resistance', false, 3), ('D', 'thermal allocation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The best orientation of the main living spaces in a building for passive solar energy gain in Bhutan is', null, 'Bhutan is in the northern hemisphere, so the sun is in the south; living spaces facing south receive the most winter sun.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Architecture", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'North', false, 1), ('B', 'West', false, 2), ('C', 'South', true, 3), ('D', 'East', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The process of supplying and removing air through an indoor space without using mechanical systems is known as', null, 'Supplying and removing air by wind and stack effect, without fans, is natural ventilation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Architecture", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tangent ventilation', false, 1), ('B', 'Active ventilation', false, 2), ('C', 'Mechanized ventilation', false, 3), ('D', 'Natural ventilation', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A passive solar home normally costs', null, 'Passive solar design uses the building itself (orientation, glazing, mass) and needs no collectors, pumps or controls, so it normally costs less than an active system.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Architecture", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'less than an active solar home', true, 1), ('B', 'same as an active solar home', false, 2), ('C', 'more than an active solar home', false, 3), ('D', 'about twice as much as an active solar home', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'LED light bulbs are usually', null, 'LED bulbs give the same light with far less power than incandescent bulbs (roughly 75-80% less).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Architecture", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above', false, 1), ('B', 'more energy efficient than standard incandescent lights', true, 2), ('C', 'equal in energy efficiency to standard incandescent lights', false, 3), ('D', 'less energy efficient than standard incandescent lights', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The main timber beam in traditional Bhutanese architecture is called', null, 'The dhung (dung) is the main horizontal timber beam; the kachen is the column and the zhu the bracket capital between them.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Architecture", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dhung', true, 1), ('B', 'Loshop', false, 2), ('C', 'Phana', false, 3), ('D', 'Kachen', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Rammed earth walls in traditional Bhutanese architecture tapers and becomes narrower as the height of walls increases to mainly', null, 'Thick bases tapering upwards lower the centre of gravity and spread the load, making rammed-earth walls more stable.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Architecture", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'improve the width of the building', false, 1), ('B', 'save on the costs of the construction', false, 2), ('C', 'provide structural stability to the walls', true, 3), ('D', 'improve the aesthetics of the façade', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Reflect on your final-year (5th year) thesis.

a) Outline the conclusions and lessons you learned in your 5th year thesis submission. (2 marks)', 'a) Thesis: a climate-responsive community centre in a cold valley town. Conclusions: a compact form oriented to the south with thermal mass and insulation can keep spaces comfortable with little heating; local materials (stone, rammed earth, timber) and traditional proportions fit the setting and the guidelines. Lessons: start every design from the site and the users; test ideas with sun-path and section studies; keep the brief realistic in cost; consult engineers early.', null, '[{"point": "Clear statement of the thesis topic, its main conclusions and two or more lessons learned (design, research, process)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Architecture", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2012-s1', 1, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Reflect on your final-year (5th year) thesis.

b) Briefly explain how you will use them in your work as an architect in Bhutan. (3 marks)', 'b) In practice in Bhutan I would study each site''s sun, slope, views and hazards before planning; orient main rooms to the south, use double glazing, insulation and thermal mass to cut heating; use local materials and craftsmen where possible; meet the building rules and traditional architecture guidelines while reinterpreting traditional elements; and work with structural engineers for earthquake safety. I would also share these lessons with clients and colleagues.', null, '[{"point": "Specific, practical ways to apply the lessons in projects in Bhutan, with examples (building types, sites, regulations, users, climate)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Architecture", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2012-s1', 2, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Rapid urbanization is taking place in many areas in Bhutan and reinforced concrete buildings are replacing our vernacular architecture.

a) As an emerging architect, what are your thoughts on this trend in Bhutan? (2 marks)', 'a) The trend is understandable but needs to be guided. RCC frames allow multi-storey, fast and relatively safe buildings that urban growth needs, but the uncritical replacement of vernacular buildings risks losing Bhutan''s identity, skills and climate-responsive wisdom.', null, '[{"point": "A clear, balanced position on the trend (benefits and concerns)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Architecture", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2012-s2', 1, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Rapid urbanization is taking place in many areas in Bhutan and reinforced concrete buildings are replacing our vernacular architecture.

b) Support your answer with brief explanations. (3 marks)', 'b) Reasons for RCC: land in towns is scarce and expensive, so taller buildings are needed; RCC is quick to build, engineers and contractors know it, and it can be designed for earthquakes. Concerns: traditional elements are often only applied as concrete or painted decoration; craft skills (zow, shingle makers) decline; RCC and brick buildings are cold in winter and have high embodied energy; old houses are demolished and townscapes lose character. Way forward: design good RCC buildings that respect traditional proportions, roofs and openings; use local stone, timber and earth where possible; insulate and orient for the climate; conserve important vernacular houses and settlements; and keep improving the guidelines so they encourage creative reinterpretation rather than imitation.', null, '[{"point": "Explanations: why RCC spreads (density, speed, cost, multi-storey, services); losses (identity, craftsmanship, climate response, embodied energy, applied decoration); way forward (reinterpret tradition, guidelines, local materials, conservation, quality RCC design)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Architecture", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2012-s2', 2, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'It is said that "an architectural style is a specific method of construction, characterized by the features that make it notable. A style may include such elements as form, method of construction, materials, and character".
List the 2 key design elements that you feel characterize traditional Bhutanese architecture. Support your answer with basic sketches. (5 marks)', 'Model answer (other well-argued pairs are accepted):
1. The raised roof: a low-pitched gable roof raised on short timber posts above the flat earthen attic floor, leaving an open, ventilated space under wide overhanging eaves; traditionally covered with timber shingles held by stones, now CGI sheets. It protects the earth walls from rain and snow and gives the attic for drying and storage, and it gives Bhutanese buildings their typical silhouette. Sketch: section through the top floor showing walls, attic floor, posts, purlins and the raised roof with deep eaves.
2. The rabsel: the projecting timber window bay on the upper floors, built of a framework of posts and rails with carved panels, small openings above and the traditional trefoil (horzhing) window shape, resting on timber cantilevers. It contrasts the light, decorated timber upper storey with the heavy masonry or rammed-earth base. Sketch: elevation of a rabsel with its sill, frames, carved panels and cornice.', null, '[{"point": "Two key design elements correctly named (e.g. the raised roof (jamthog/ gable roof with open attic); the rabsel (projecting timber window bay); tapering whitewashed walls; the cornice of timber members (bogh, cham); kachen-zhu column system)", "marks": 1}, {"point": "Each element explained: form, construction, materials and why it characterises the style", "marks": 2}, {"point": "Basic labelled sketches of both elements", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Architecture", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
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
  values ('ME', 'short_answer', 'Environmentally sensitive "green" architecture is emerging in significance in the policies of the Government of Bhutan and the Bhutan Green Buildings Guidelines are being drafted.
List 2 key environmentally sensitive principles you would employ in the design of buildings in Phuntsholing and briefly explain how you would incorporate them in your design. Use sketches to support your answer where applicable. (5 marks)', 'Phuntsholing is hot and humid with heavy monsoon rain, so the principles differ from the cold valleys:
1. Passive cooling and natural ventilation: orient the long sides north and south and open them to the prevailing breeze; use narrow plans for cross-ventilation, high ventilators or a stair shaft for stack ventilation, high ceilings, courtyards and shaded verandahs; ceiling fans instead of air-conditioning where possible. Sketch: section with arrows showing air entering low on the windward side and leaving high on the leeward side.
2. Shading and control of heat gain: deep roof overhangs, chhajjas and louvres over windows, especially on the east and west; light-coloured, reflective and insulated roofs; planting of trees and green areas around the building; avoid large unshaded glazing.
(Other accepted principles: rainwater harvesting and good storm drainage for the monsoon; energy-efficient lighting and appliances; water-saving fittings; local, low-embodied-energy materials.)', null, '[{"point": "Two relevant principles for Phuntsholing''s hot-humid subtropical climate (e.g. passive cooling/ natural ventilation; solar shading and heat-gain control; rainwater harvesting and drainage; energy and water efficiency; local and low-embodied-energy materials)", "marks": 1}, {"point": "How each is put into the design, with specific measures (orientation, cross-ventilation, stack effect, overhangs, louvres, light roofs, insulation, courtyards, trees, rainwater tanks)", "marks": 3}, {"point": "Supporting sketch (e.g. section showing cross-ventilation and shading)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Architecture", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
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
  values ('ME', 'passage', 'CASE I
Answer both parts of this case.

Question 1: Some practising architects in Bhutan claim that the "Traditional Guidelines" and Building Regulations in Bhutan compromise and restrict their creativity, while others argue that these guidelines and regulations are necessary for a country like Bhutan.
What is your take as an emerging architect on the "Traditional Guidelines" and Building Regulations in Bhutan? List some of the advantages and disadvantages, and specify any necessary changes you would propose for the development of architecture in Bhutan. Support your answer with explanations, examples and sketches. (30 marks)', 'Position (example): the guidelines and regulations are necessary in Bhutan, but they should guide principles rather than prescribe decoration, so that creativity is channelled, not stopped.
Advantages: they protect Bhutan''s distinct identity and the harmony of towns and villages, an expression of the culture pillar of Gross National Happiness; they keep traditional elements (roof, cornice, rabsel, window shapes, proportions) and so keep craft skills alive; building regulations make buildings safer (structure, seismic design, fire escape, access), control density, height, setbacks and coverage, and protect heritage sites, views and sacred places.
Disadvantages: the rules are often applied mechanically - traditional elements are added to RCC boxes as concrete or paint; architects copy standard solutions; new building types (hospitals, malls, apartments, airports, industry) have no traditional model and are forced into unsuitable forms; new materials and sustainable technologies (large glazing for solar gain, green roofs) may be discouraged; approvals can be slow and costly.
Proposed changes: base the guidelines on principles (proportion, roof form, base-middle-top, materials, colours, relation to landscape) with room for contemporary interpretation; apply different levels of control in heritage zones, town centres and new areas; set up design review panels of experienced architects to approve innovative designs; add energy-efficiency, accessibility and seismic requirements; update the guidelines regularly and train architects, engineers and craftsmen.
Examples and sketches: a new public building that uses the traditional roof, base and proportions with modern structure and glazing, compared with an RCC block carrying painted ''traditional'' details.', null, '[{"point": "A clear, reasoned position on the guidelines and regulations", "marks": 5}, {"point": "Advantages: national identity and harmony of townscapes, preservation of culture (GNH), safety and quality (structure, fire, access), orderly urban development (setbacks, heights, coverage), protection of heritage settings", "marks": 8}, {"point": "Disadvantages: elements applied as decoration on RCC, standard solutions and copying, limits on new building types and materials, cost, slow approvals, less innovation", "marks": 7}, {"point": "Proposed changes: performance- and principle-based guidelines, zones with different rules, design review panels, guidance on reinterpretation, energy and seismic rules, training and regular updating", "marks": 6}, {"point": "Bhutanese examples and sketches (e.g. good reinterpretations vs. applied decoration)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Architecture", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2012-case1', 1, null, null, (select id from public.specialisations where code = 'architecture'), null)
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
  values ('ME', 'passage', 'CASE I
Answer both parts of this case.

Question 2: The celebrated Brazilian architect Oscar Niemeyer made this famous comment on his design philosophy:
"I am not attracted to straight angles or to the straight line, hard and inflexible, created by man. I am attracted to free-flowing, sensual curves. The curves that I find in the mountains of my country, in the sinuousness of its rivers, in the waves of the ocean, and on the body of the beloved woman. Curves make up the entire Universe, the curved Universe of Einstein."
What are the foremost design philosophies or theories that influence you as an emerging architect? Support your answer with explanations and examples. You may use illustrations where necessary. (20 marks)', 'Any well-explained answer is accepted. Example:
1. Critical regionalism (Kenneth Frampton): modern architecture that responds to the local place - climate, topography, light, materials and culture - instead of a universal style. Examples: Geoffrey Bawa''s buildings in Sri Lanka, Balkrishna Doshi''s Sangath in Ahmedabad. It suits Bhutan: new buildings can use modern structure while learning from dzongs and farmhouses (sloping sites, courtyards, raised roofs, thick walls).
2. Organic architecture (Frank Lloyd Wright): buildings in harmony with nature and the site, using natural materials and flowing spaces; Fallingwater sits on its waterfall. Like Niemeyer''s curves drawn from mountains and rivers, it encourages designs that follow the land - important on Bhutan''s steep slopes.
3. Sustainable design: reduce energy and resource use through passive solar design, local materials and long life.
How they influence me: I start from the site and its landscape, design with the climate, use local materials, and interpret tradition in a contemporary way rather than copy it. Illustration: a section of a house stepping down a slope with a raised roof and south-facing glazing.', null, '[{"point": "One or more design philosophies/ theories clearly named and explained (e.g. functionalism, organic architecture, critical regionalism, sustainable/ green design, contextualism, minimalism, phenomenology)", "marks": 8}, {"point": "Examples of architects and buildings that show them", "marks": 6}, {"point": "Personal link: how the philosophy shapes the candidate''s own design approach, especially in Bhutan; illustrations", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Architecture", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2012-case1', 2, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Mr. Tenzin and his wife Dorji Yangzom are professionals in their 40s. They have studied and travelled widely around the world. They have 2 children in their early teens. The couple recently bought a plot of land on a gentle mountain slope just outside of Thimphu (on the way to Paro). They would like to have their dream house designed for their family.
The budget for the project is not a big restriction but it must be cost efficient. The couple would like an environmentally friendly and energy efficient house built mainly with natural materials wherever feasible. They would like a design that is creative and they are flexible about the spatial requirements and layouts (which they will leave up to the recommendations of the Architect). Besides the other spaces, they would like a home office space for 2 people with a view that faces the valley below to work on their projects during the weekends.
The plot is 25 m x 18 m and is rectangular in shape. The longer side faces South and the valley below. The best views are to the East. The road access to the plot is from the West. (Plot sketch: a 25 m x 18 m rectangle with the 25 m sides running east-west; north is up.)

Question 1: Explain how you would approach this project to meet the clients'' objectives and dreams while being creative as an architect and abiding by local regulations for construction. (10 marks)', 'Approach: hold briefing meetings with Mr. Tenzin and Dorji Yangzom to understand their lifestyle, the ideas they collected while travelling, the children''s needs and their wish for a creative, green and cost-efficient house. Prepare a space programme (living, dining, kitchen, altar room, master bedroom, two children''s bedrooms, guest room, home office for two facing the valley, toilets, store, utility, parking, garden).
Study the 25 m x 18 m site: contour survey of the gentle slope, sun path (south sun), views to the east and the valley to the south, road access from the west, prevailing wind, soil and drainage, and water, power and sewer connections. Check the local rules: setbacks, plot coverage, height and number of storeys, parking, the traditional architecture guidelines and the approval procedure.
Then develop alternative design options, test them against the brief, the budget and the rules, choose a concept with the clients, and coordinate with structural and services engineers.', null, '[{"point": "Brief: meet the clients, understand their lifestyle, travel experience and dreams; list spaces (incl. home office for 2 with valley view), budget and cost efficiency, green and energy-efficient goals, natural materials", "marks": 4}, {"point": "Site study and rules: survey and contours, south slope and valley, east views, west road access, sun, wind, soil, services; building rules (setbacks, coverage, height, traditional guidelines) and approvals", "marks": 4}, {"point": "Creative process: options, concept, client feedback, consultants, cost checks", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Architecture", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2012-case2', 1, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Mr. Tenzin and his wife Dorji Yangzom are professionals in their 40s. They have studied and travelled widely around the world. They have 2 children in their early teens. The couple recently bought a plot of land on a gentle mountain slope just outside of Thimphu (on the way to Paro). They would like to have their dream house designed for their family.
The budget for the project is not a big restriction but it must be cost efficient. The couple would like an environmentally friendly and energy efficient house built mainly with natural materials wherever feasible. They would like a design that is creative and they are flexible about the spatial requirements and layouts (which they will leave up to the recommendations of the Architect). Besides the other spaces, they would like a home office space for 2 people with a view that faces the valley below to work on their projects during the weekends.
The plot is 25 m x 18 m and is rectangular in shape. The longer side faces South and the valley below. The best views are to the East. The road access to the plot is from the West. (Plot sketch: a 25 m x 18 m rectangle with the 25 m sides running east-west; north is up.)

Question 2: Propose a design concept with explanations of why and how you have arrived at the concept. (10 marks)', 'Concept (example): ''a sun-catching house that steps with the slope''. A long, narrow house laid along the east-west axis so the long side faces south to the winter sun and the valley; it steps down the gentle slope in two levels to reduce cutting. Entrance, parking and service spaces at the west end next to the road access act as a buffer; living and dining in the middle open onto a south terrace and garden; the home office for two sits at the east end on the upper level with a large corner window towards the eastern views and the valley; bedrooms are on the upper level on the south side; stores, toilets and stair are on the north side as a thermal buffer.
Why: south orientation gives free heat and light in Thimphu''s cold winters; a compact, well-insulated form with thermal mass (rammed earth or stone) saves energy; local natural materials meet the clients'' wish; the creative form comes from the site''s slope and views, while the roof, proportions and timber windows respect the traditional guidelines.', null, '[{"point": "A clear concept (e.g. a linear house along the east-west axis, stepping with the slope, opening south to the sun and valley, with the home office at the east end for the views)", "marks": 5}, {"point": "Reasons from the brief (green, energy-efficient, natural materials, creative, family needs, office view) and the site (south slope, east views, west access)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Architecture", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2012-case2', 2, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Mr. Tenzin and his wife Dorji Yangzom are professionals in their 40s. They have studied and travelled widely around the world. They have 2 children in their early teens. The couple recently bought a plot of land on a gentle mountain slope just outside of Thimphu (on the way to Paro). They would like to have their dream house designed for their family.
The budget for the project is not a big restriction but it must be cost efficient. The couple would like an environmentally friendly and energy efficient house built mainly with natural materials wherever feasible. They would like a design that is creative and they are flexible about the spatial requirements and layouts (which they will leave up to the recommendations of the Architect). Besides the other spaces, they would like a home office space for 2 people with a view that faces the valley below to work on their projects during the weekends.
The plot is 25 m x 18 m and is rectangular in shape. The longer side faces South and the valley below. The best views are to the East. The road access to the plot is from the West. (Plot sketch: a 25 m x 18 m rectangle with the 25 m sides running east-west; north is up.)

Question 3: Support your design concept with basic schematic design illustrations: site layout with access road, parking and landscaping details, floor plans, elevations and sections. Please do not forget to indicate the north direction in your illustrations. (20 marks)', 'Site layout (1:200): the 25 m x 18 m plot with contours falling to the south; access drive and parking for two cars from the road on the west; the house set along the east-west axis with setbacks; south-facing terraced garden and lawn; vegetable garden; trees on the west for afternoon shade and on the north as a windbreak; rainwater tank and septic tank/ sewer connection; north point and scale.
Floor plans (1:100): lower level - entrance, living, dining, kitchen, guest room and toilet, store; upper level - master bedroom, two children''s bedrooms, altar room, family toilet and the home office for two at the east end with windows to the east and south; furniture, dimensions and stairs.
Elevations: south elevation with large glazing and timber windows, overhangs and the raised roof; east elevation with the office window; materials (rammed earth or stone, timber, shingles or CGI).
Section across the slope: split levels, attic and roof, the winter sun (low angle) entering and the summer sun shaded by the overhang.', null, '[{"point": "Site layout: 25 m x 18 m plot, road and access from the west, parking, house position with setbacks, contours, garden and landscaping, north point", "marks": 6}, {"point": "Floor plans: all spaces including the home office for 2 facing the valley/ east, circulation, furniture, dimensions", "marks": 7}, {"point": "Elevations showing the creative but contextual character and materials", "marks": 3}, {"point": "Sections: levels on the slope, roof, sun angles; labels, scale and overall quality", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Architecture", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2012-case2', 3, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Mr. Tenzin and his wife Dorji Yangzom are professionals in their 40s. They have studied and travelled widely around the world. They have 2 children in their early teens. The couple recently bought a plot of land on a gentle mountain slope just outside of Thimphu (on the way to Paro). They would like to have their dream house designed for their family.
The budget for the project is not a big restriction but it must be cost efficient. The couple would like an environmentally friendly and energy efficient house built mainly with natural materials wherever feasible. They would like a design that is creative and they are flexible about the spatial requirements and layouts (which they will leave up to the recommendations of the Architect). Besides the other spaces, they would like a home office space for 2 people with a view that faces the valley below to work on their projects during the weekends.
The plot is 25 m x 18 m and is rectangular in shape. The longer side faces South and the valley below. The best views are to the East. The road access to the plot is from the West. (Plot sketch: a 25 m x 18 m rectangle with the 25 m sides running east-west; north is up.)

Question 4: List and briefly explain the standard phases of services and the deliverables for each phase of work that you as an architect will provide to the clients during the design phase and also during the construction phase of the project. (10 marks)', 'Design phase:
1. Inception/ briefing - meet the clients, agree the scope and fees; deliverables: brief and space programme, site survey and analysis, preliminary budget.
2. Concept (schematic) design - deliverables: concept sketches and options, site plan, outline plans, sections and 3D sketches, rough cost estimate.
3. Design development - deliverables: developed plans, elevations and sections, outline specification of materials, coordination with structural and services engineers, updated estimate.
4. Statutory approval - deliverables: drawings and forms for building permit approval by the municipality or dzongkhag.
5. Working (construction) drawings and tender - deliverables: detailed architectural drawings and details, structural, electrical and plumbing drawings, specifications, bill of quantities and detailed estimate, tender documents.
Construction phase:
6. Tendering and contract - invite and evaluate bids, recommend the contractor, prepare the contract.
7. Construction supervision - periodic site visits and inspections, clarifications and additional drawings, approval of materials and samples, handling variations, checking the contractor''s bills and issuing payment certificates, minutes of site meetings.
8. Completion and handing over - snag list, completion certificate, as-built drawings, occupancy approval, and inspection at the end of the defects liability period.', null, '[{"point": "Design phase stages: briefing/ inception, concept or schematic design, design development, approval drawings, working (construction) drawings, tender documents", "marks": 5}, {"point": "Deliverables for each (programme, site analysis, concept sketches and options, developed plans and 3D views, approval set, working drawings, specifications, BOQ and estimate, tender documents)", "marks": 2}, {"point": "Construction phase: tender evaluation and contract, site supervision and inspections, clarifications and variations, certificates of payment, completion and handing-over, as-built drawings, defects liability", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Architecture", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2012-case2', 4, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Compared with fired clay bricks, rammed-earth walls built with soil dug on site have', null, 'Rammed earth is only compacted, not fired, and is not transported far, so its embodied energy is very low; it also has high thermal mass.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'no thermal mass', false, 1), ('B', 'much lower embodied energy', true, 2), ('C', 'the same embodied energy', false, 3), ('D', 'much higher embodied energy', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a set of drawings submitted for a building permit, the drawing that shows the plot boundary, the footprint of the building, setbacks, access road and parking is the', null, 'The site plan shows the whole plot with the building''s position, setbacks, access, parking and services; floor plans show the rooms of each floor.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'site plan', true, 1), ('B', 'section', false, 2), ('C', 'floor plan', false, 3), ('D', 'elevation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The main purpose of raising the plinth of a building above the surrounding ground is to', null, 'A raised plinth keeps rain and surface water from entering and reduces rising damp; it also protects the base of the walls.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'reduce the wind load', false, 1), ('B', 'increase the floor area', false, 2), ('C', 'keep surface water and dampness out of the building', true, 3), ('D', 'reduce the cost of the foundation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A roof that slopes down to the eaves on all four sides is called a', null, 'A hipped roof slopes on all four sides; a gable roof has two slopes with triangular gable walls at the ends; a lean-to has one slope.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'lean-to roof', false, 1), ('B', 'flat roof', false, 2), ('C', 'hipped roof', true, 3), ('D', 'gable roof', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The projecting moulding that crowns the top of a wall or building, just below the roof eaves, is called the', null, 'A cornice is the projecting crowning moulding at the top of a wall; the plinth is at the base, the dado on the lower part of an inside wall and the sill under a window.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'plinth', false, 1), ('B', 'dado', false, 2), ('C', 'sill', false, 3), ('D', 'cornice', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A traditional Bhutanese dzong typically houses', null, 'Dzongs combine religious and civil functions: the monk body (dratshang) and the district (dzongkhag) administration share the fortress, usually in separate courtyards.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'only a market and shops', false, 1), ('B', 'only a royal palace', false, 2), ('C', 'both the monastic body and the district administration', true, 3), ('D', 'only a military garrison', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Wattle and daub walls are made of', null, 'The wattle is the woven lattice (timber strips, reeds or bamboo) and the daub is the mud or clay mix plastered on it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'a woven lattice of thin timber strips or bamboo plastered with mud, clay or dung', true, 1), ('B', 'dressed stone laid in mud mortar', false, 2), ('C', 'sun-dried mud bricks', false, 3), ('D', 'rammed layers of moist earth between shutters', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
commit;

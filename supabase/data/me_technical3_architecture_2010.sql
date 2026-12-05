-- ME Paper III (Technical, Architecture): BCSE 2010, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'architecture', 'Architecture' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'architecture') is null then raise exception 'unknown specialisation architecture'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A public square in a Roman city flanked by the principal religious and official buildings is called', null, 'The forum was the central public square of a Roman town, lined by temples, the basilica and other official buildings; the agora is its Greek equivalent.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Architecture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Adytum', false, 1), ('B', 'Corona', false, 2), ('C', 'Agora', false, 3), ('D', 'Forum', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A continuous colonnade around a temple is known as', null, 'A peristyle is a continuous row of columns surrounding a building or a court; a temple with such a colonnade is described as peripteral.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Architecture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Peristyle', true, 1), ('B', 'Peripteral', false, 2), ('C', 'Prostyle', false, 3), ('D', 'Pulvinus', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A high wall with a band of narrow windows along the very top which usually rises above adjoining roofs is called', null, 'A clerestory is the upper part of a wall, above the adjoining roofs, pierced by a row of windows to light the interior (e.g. the nave of a church).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Architecture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dormer', false, 1), ('B', 'Aisles', false, 2), ('C', 'Clerestory', true, 3), ('D', 'Oculus', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The sides of doors and windows are known as', null, 'Jambs are the vertical sides of a door or window opening; the sill is at the bottom and the lintel at the top.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Architecture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Lintels', false, 1), ('B', 'Jambs', true, 2), ('C', 'Stiles', false, 3), ('D', 'Sills', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Rusticated masonry blocks placed to give emphasis to the corner of a building is known as', null, 'Quoins are large, often rusticated, dressed stones laid at the corners of a building to strengthen and emphasise them.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Architecture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Stretchers', false, 1), ('B', 'Closers', false, 2), ('C', 'Quoins', true, 3), ('D', 'Headers', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the sketch of a typical church plan shown in the figure, the area marked by the letter X is referred to as', null, 'X lies in the long western arm between the two rows of columns: the nave. The cross arms are the transepts and the rounded east end is the apse.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Architecture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), '/papers/me/tech3-architecture-2010-church-plan.png')
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Nave', true, 1), ('B', 'Apse', false, 2), ('C', 'Transept', false, 3), ('D', 'Aisles', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'U-value of a material is a measure of its', null, 'The U-value (W/m2K) is the thermal transmittance - the rate of heat flow through one square metre of an element per degree of temperature difference.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Architecture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Thermal transmittance', true, 1), ('B', 'Thermal resistivity', false, 2), ('C', 'Thermal conductivity', false, 3), ('D', 'Thermal resistance', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'All of the following defects in timber are due to seasoning EXCEPT', null, 'Warp, bow and cup are distortions caused by uneven shrinkage during seasoning; burls are natural growth defects (abnormal swellings) of the tree.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Architecture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cup', false, 1), ('B', 'Warp', false, 2), ('C', 'Bow', false, 3), ('D', 'Burls', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Small pieces of stones, glass, etc (generally of different colours) laid in cement mortar to form artistic patterns for flooring, dados, etc is called', null, 'Mosaic is made of small coloured pieces of stone, marble or glass set in cement mortar to form patterns on floors and dados.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Architecture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mat-finish', false, 1), ('B', 'Mastic', false, 2), ('C', 'Mosaic', true, 3), ('D', 'Parquet', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT TRUE about seasoning of timber?', null, 'Seasoning reduces the moisture content to about the equilibrium value for use (around 10-15%); it does not remove all moisture.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Architecture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A certain amount of moisture is allowed to remain', false, 1), ('B', 'Increases the strength of timber', false, 2), ('C', 'Increases the durability of timber', false, 3), ('D', 'Removes all the moisture from the timber', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a stone wall, individual stones should be placed with', null, 'In walls the load is vertical, so stones are laid with their natural beds horizontal (perpendicular to the pressure) for maximum strength and weather resistance.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Architecture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Natural beds always perpendicular to that of the previous course', false, 1), ('B', 'Natural beds radial', false, 2), ('C', 'Natural beds horizontal', true, 3), ('D', 'Natural beds vertical', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In masonry walls the terms ''butt'', ''rebated'' and ''cramped'' refers to kinds of', null, 'Butt, rebated, joggled, cramped and dowelled are kinds of joints in stone masonry.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Architecture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Courses', false, 1), ('B', 'Copings', false, 2), ('C', 'Dressing', false, 3), ('D', 'Joints', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which famous architect developed the Modulor, a system of measurement based on the Golden Section and Fibonacci numbers, tailored to the average human body?', null, 'Le Corbusier developed the Modulor (published 1948), a scale of proportions based on the human body and the golden ratio.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Architecture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'I M Pei', false, 1), ('B', 'Le Corbusier', true, 2), ('C', 'Frank Lloyd Wright', false, 3), ('D', 'Oscar Niemeyer', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which famous architect believed that there was a realm of the divine within nature and all architecture was ''a sermon in stone''?', null, 'Frank Lloyd Wright saw nature as the body of God and believed all his architecture was sacred; his organic architecture follows nature.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Architecture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Frank Lloyd Wright', true, 1), ('B', 'Louis Sullivan', false, 2), ('C', 'Alvar Aalto', false, 3), ('D', 'Le Corbusier', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The sketch in the figure shows one of the well-known churches. Name it.', null, 'The twin western towers, rose window, slender central spire and flying buttresses identify Notre Dame Cathedral, Paris (Gothic).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Architecture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), '/papers/me/tech3-architecture-2010-church.png')
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Notre Dame Cathedral, Paris', true, 1), ('B', 'St Paul''s Cathedral, London', false, 2), ('C', 'Westminster Abbey, London', false, 3), ('D', 'St. Peter''s Basilica, Rome', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The generally accepted sequence in the evolution of the classical orders is', null, 'The Greek orders developed in the sequence Doric, then Ionic, then Corinthian.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Architecture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ionic, Corinthian, Doric', false, 1), ('B', 'Doric, Corinthian, Ionic', false, 2), ('C', 'Ionic, Doric, Corinthian', false, 3), ('D', 'Doric, Ionic, Corinthian', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In perspective drawing, the further the picture plane is from the Observer, the drawing will be', null, 'With the picture plane between observer and object, moving it further from the observer (nearer the object) enlarges the projected drawing.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Architecture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Same', false, 1), ('B', 'Smaller', false, 2), ('C', 'All of the above', false, 3), ('D', 'Larger', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In designing for cross ventilation, for a given elevational area and a given total wind force, the largest air velocity will be obtained', null, 'Air speed inside is greatest when the inlet is small and the outlet large: the air accelerates through the small inlet.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Architecture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'By having only one opening', false, 1), ('B', 'Through a large inlet opening with a small outlet', false, 2), ('C', 'Through a small inlet opening with a large outlet', true, 3), ('D', 'By maintaining same area for both the openings', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Name the type of masonry bond shown in the sketch of brick work in the figure.', null, 'Each course is either all headers or all stretchers, with alternate courses of headers and stretchers: English bond. (Flemish bond alternates headers and stretchers within each course.)', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Architecture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), '/papers/me/tech3-architecture-2010-brick-bond.png')
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'English Bond', true, 1), ('B', 'Flemish Bond', false, 2), ('C', 'Stretcher Bond', false, 3), ('D', 'Header Bond', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When designing and planning on slopes, it is best to place building/ street', null, 'Placing buildings and streets along the contours keeps gradients gentle and reduces cutting, filling, retaining walls and erosion.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Architecture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Across the contour', false, 1), ('B', 'Along the contour', true, 2), ('C', 'Diagonal to the contour', false, 3), ('D', 'On a leveled ground', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'List three ''sustainable'' concepts found in a traditional Bhutanese house and describe them briefly. You may use illustrations and sketches to aid your description.', '1. Local, natural and low-energy materials: walls of rammed earth or stone with mud mortar, timber frames, bamboo mats and (formerly) wooden shingle roofs are taken from the site or nearby forests. They need little processing energy, are recyclable and return to the earth when the house is abandoned.
2. Passive climate design: thick earth or stone walls give thermal mass that stores the day''s heat and releases it at night; houses are compact, face the sun (south or east) with small windows on the cold sides, and the living floor is upstairs above the ground floor used for animals and storage, which rises warm air into the living area.
3. Ventilated attic and roof: the raised roof with an open attic (sketch: roof on short posts above the top floor) protects the walls from rain, lets air flow to dry hay, grain and chillies, and keeps the living rooms dry.
4. Repairable, demountable construction: timber parts are joined with interlocking joints and pegs, without nails, so they can be taken apart, repaired and reused.
5. Siting: houses are built on less fertile slopes near the fields, leaving flat land for crops, and are clustered to share resources.
(Any three, each with a short description and sketch, earn full marks.)', null, '[{"point": "Three concepts named (1 mark for three): e.g. local natural materials; passive climate design (thermal mass, orientation, compact form); multi-use attic and ventilated roof; mixed use with animals below; flexible, repairable, demountable timber construction; siting on slopes without loss of farmland", "marks": 2}, {"point": "Each concept described with how it saves energy/ resources or fits the environment (1 mark each), sketches where useful", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Architecture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'S31', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S31' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S31';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S31';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S31';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'The great French architect Le Corbusier famously stated that ''the building is a machine for living in''. Do you agree with the statement? Give reasons for your views.', 'Le Corbusier wrote this in ''Towards a New Architecture'' (1923). He admired ships, cars and aeroplanes, which are designed rationally for their purpose without decoration, and argued that houses should likewise be designed efficiently around the needs of their users, use standard components and modern technology (reinforced concrete, mass production) and provide light, air and hygiene for everyone. His Villa Savoye and Unite d''Habitation show this approach.
I agree only partly. The statement is right that a building must work well: good planning, efficient circulation, comfort, daylight, ventilation, energy efficiency and economy are essential, and standardisation helps provide affordable housing.
But a building is more than a machine. It expresses culture, beliefs and identity, responds to its place and climate, and affects people''s emotions and well-being. In Bhutan, a house includes a choesham (shrine room), traditional proportions, painted motifs and the rabsel, which have meanings beyond function, and the government protects these values through architectural guidelines. Purely ''machine-like'' design has also produced monotonous, placeless buildings in many cities.
So I would say a building should work as efficiently as a machine, but it is a home for living people and a part of their culture, and must also give delight and meaning.', null, '[{"point": "Meaning explained: from ''Vers une architecture'' (1923) - a house should be designed rationally and efficiently like a machine (ship, car, aeroplane), function-driven, standardised, using modern technology and mass production", "marks": 2}, {"point": "Clear position with reasons: for - efficiency, function, hygiene, light and air, affordability, industrialised construction; against/ limits - buildings also carry culture, identity, spirituality, emotion, place, climate and context (e.g. Bhutanese architecture, GNH); risk of soulless, uniform buildings", "marks": 2}, {"point": "Example(s) and a balanced conclusion", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Architecture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'S32', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S32' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S32';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S32';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S32';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In Bhutanese architecture there is a term called ''thobthang'' that determines the entitlement of various architectural elements. How relevant is such a system to the present context? Use examples to illustrate your answer.', 'Thobthang means entitlement: the traditional system that decides which architectural elements a building - and its owner - may use according to its status. For example, the kemar (red-ochre band below the roof) and the golden serto (roof finial) are reserved for religious buildings, dzongs and royal residences; certain painted motifs, roof forms and elaborate rabsel types are reserved for buildings of higher rank, while ordinary houses use simpler forms.
Relevance today:
1. It is still relevant because it keeps the visual hierarchy of Bhutanese settlements: anyone can recognise a lhakhang or dzong from its kemar and roof, and sacred symbols are not trivialised. It supports Bhutanese identity and heritage, which the government protects through its traditional architecture guidelines.
2. However, modern building types (hotels, offices, banks, apartment blocks, schools) did not exist when the system developed, so its rules must be interpreted. Commercial buildings sometimes use elaborate rabsels or religious motifs as decoration, which can confuse meanings. Strict class-based entitlement can also conflict with modern ideas of equality and adds cost to ordinary builders.
Conclusion: the principle remains relevant for religious and national buildings and for the sacred symbols, but it needs to be written into clear, updated guidelines that suit new building types instead of being applied by status alone.', null, '[{"point": "Meaning: thobthang = entitlement/ privilege - who may use which architectural elements (e.g. kemar red band, golden roof/ serto finial, certain rabsel types, paintings, roof forms) according to the building''s status - religious, government, royal or private", "marks": 1.5}, {"point": "Relevance (for): keeps the hierarchy and meaning of religious and state buildings (dzongs, lhakhangs), protects identity and heritage, part of Driglam Namzhag and traditional architecture guidelines", "marks": 1.5}, {"point": "Limits/ against: modern building types (hotels, offices, apartments, schools) and owners do not fit the old categories; elements copied for decoration lose meaning; equality and cost issues; needs clear, updated rules", "marks": 1}, {"point": "Examples and a balanced conclusion", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Architecture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'S33', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S33' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S33';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S33';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S33';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In your opinion which design factors should have the most influence on the building form? You may use drawings or sketches to illustrate your answer.', 'Several factors shape a building''s form; in my opinion the most important are:
1. Function and users: the activities and spaces needed (the programme) and how people move between them set the basic size, layout and relationships of the form.
2. Site and context: slope, soil, views, access and neighbouring buildings. On Bhutan''s steep sites, forms that step along the contours reduce cutting and retaining walls.
3. Climate: sun path, wind, rainfall and snow. In Bhutan''s cold climate, compact forms facing south or east with heavy walls and pitched, overhanging roofs that shed rain and snow are appropriate; in hot, humid southern towns, open forms with deep verandahs and cross ventilation suit better.
4. Structure, materials and safety: Bhutan lies in a high seismic zone, so simple, symmetrical, regular plans and elevations and suitable materials shape the form.
5. Culture and regulations: traditional architecture guidelines (pitched roof, rabsel, proportions), height limits and setbacks give Bhutanese buildings their identity.
6. Budget and aesthetics complete the decision.
Function, site and climate should have the most influence, because a form that fits its purpose, site and climate is comfortable, safe and economical; culture and regulations then give it identity. (A sketch of a stepped house on a slope with a south-facing front and pitched roof illustrates this.)', null, '[{"point": "Factors named and explained (any 4-5): function/ user needs (programme); site and context - topography, slope, views, access; climate - sun, wind, rainfall, snow, orientation, passive design; culture, beliefs and regulations (traditional architecture guidelines, bylaws, setbacks, height); structure, materials and seismic safety; economy/ budget; aesthetics", "marks": 3}, {"point": "Opinion on which should have most influence, with reasons and examples (e.g. pitched roofs and compact forms for Bhutan''s climate and earthquakes)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Architecture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'S34', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S34' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S34';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S34';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S34';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I (question 35)
Architecture is often stated to be an outward expression of inwardly held beliefs.

1. Giving specific examples, state how such ''expressions'' are observed in Bhutanese architecture and settlement patterns. Use illustrations and sketches as necessary. (25 marks)', 'Bhutanese architecture expresses Buddhist and older animist beliefs at every scale:
1. Sacred and civil buildings: the dzong combines the monastic body and the civil administration in one fortress, expressing the dual system of governance. The central utse tower holds the main lhakhangs, the highest and most sacred point; courtyards for the monks and for the administration are on either side. Dzongs, lhakhangs and chortens are sited on ridges, spurs and river confluences chosen with astrological and geomantic rituals.
2. Symbols and hierarchy: the kemar band and golden serto mark sacred buildings; thobthang (entitlement) reserves certain elements for religious and high-status buildings. Chortens, mani walls, prayer flags and water-driven prayer wheels mark paths and bridges, so the whole landscape expresses faith.
3. Houses: each farmhouse has a choesham (shrine room), placed on the top floor in the best position; the vertical order - animals on the ground floor, people and grain above, the shrine at the top - reflects the hierarchy of purity. Paintings of the phallus and auspicious symbols (tashi tagye), carved wooden phalluses at the corners of the eaves and prayer flags on the roof protect the household from evil. Every stage of construction is started with rituals on auspicious days.
4. Settlement patterns: villages grow around and below a lhakhang (houses are not built above it), are clustered on slopes leaving flat land for paddy, and respect local deities (lu, tsen, zhidag): springs, large trees, rocks and cliffs are left undisturbed and marked with small shrines (lhabab). Paths circle sacred sites so people can circumambulate them.
(Sketches: a section of a farmhouse showing the floors and shrine; a plan of a dzong with the utse; a village around a lhakhang.)', null, '[{"point": "Religious buildings: dzongs (combined religious and civil seat - utse tower at the centre, dual system), lhakhangs, goendeys, chortens, mani walls, prayer flags; siting on ridges/ confluences, sacred geography, geomancy (sa-chog, site rituals)", "marks": 7}, {"point": "Houses: choesham (shrine room) on the top/ best floor, hierarchy of floors (animals below, people and shrine above), protective symbols - phallus paintings, wooden phallus at eaves, auspicious signs (tashi tagye), kemar only for sacred buildings, thobthang; consecration rituals at construction stages", "marks": 7}, {"point": "Settlement patterns: villages around a lhakhang, houses below and not above the temple, clustering on slopes leaving flat land for fields, respect for deities of place (lu, tsen) - streams, trees, rocks left undisturbed; circumambulation paths, prayer wheels at water", "marks": 6}, {"point": "Use of sketches/ examples (named dzongs, villages), organisation and clarity", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answers vary: credit well-explained examples and sensible applications; sketches cannot be shown on screen."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Architecture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2010-case1', 1, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 15.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 6.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I (question 35)
Architecture is often stated to be an outward expression of inwardly held beliefs.

2. Explain how the essential features of these ''expressions'' could be used in the context of modern buildings and urban settlements in Bhutan. Use illustrations and sketches as necessary. (25 marks)', 'The essence of these expressions is respect for the sacred and for nature, harmony with the landscape, a clear hierarchy and community life. These can guide modern design without simply copying old forms:
1. Buildings: design modern houses and apartments with a choesham or a quiet space for prayer; keep human scale, two to five storeys, pitched roofs with an open attic, rabsel and traditional proportions as required by the traditional architecture guidelines; use motifs, colours and the kemar only where entitled, so that religious buildings keep their distinction. Combine this with modern needs: seismic design, insulation, daylight and services. Avoid simply putting traditional decoration on top of concrete boxes; let the principles of proportion, solid and void and roof form shape the design.
2. Rituals and community: continue site rituals and consecration, provide community halls, lhakhangs and spaces for festivals in new neighbourhoods.
3. Urban settlements: make dzongs, lhakhangs and chortens focal points of town plans and keep view corridors to them; protect sacred sites, springs, rivers and old trees as green and blue corridors (e.g. river buffers in Thimphu); plan streets and buildings along contours; create clustered, walkable neighbourhoods around a centre, with circumambulation paths and open spaces; limit building heights so towns stay below the ridges and in harmony with the landscape.
4. Sustainability: the traditional respect for nature translates into green buildings - local materials, passive solar design, rainwater harvesting and waste management - in line with GNH.
(Sketches: a modern apartment block with traditional proportions and roof; a neighbourhood plan around a lhakhang and open space with protected stream.)', null, '[{"point": "Principles, not copying: respect for nature and sacred sites, hierarchy, harmony with landscape, community focus, moderation - expressed with modern materials, functions and codes (traditional architecture guidelines)", "marks": 7}, {"point": "Buildings: shrine rooms/ quiet spaces in homes and offices, appropriate use of rabsel, pitched roofs, proportions, colours and motifs according to building type (thobthang respected - kemar only on religious buildings), consecration rituals, human scale and height limits", "marks": 7}, {"point": "Urban settlements: plan towns around religious/ civic centres and open spaces (e.g. Thimphu structure plan, chorten/ lhakhang as focal points), protect sacred sites, rivers, trees as green buffers; follow contours; pedestrian and circumambulation routes; mixed-use clusters; views to dzongs not blocked", "marks": 7}, {"point": "Examples, sketches, critical view (avoid facade-only traditional decoration on concrete boxes), organisation", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answers vary: credit well-explained examples and sensible applications; sketches cannot be shown on screen."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Architecture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2010-case1', 2, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 15.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 6.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II (question 36)
Ms Choki and her husband Mr Penjore are a middle-aged Bhutanese couple with a 23-year-old daughter who still lives with them. They recently moved to Trashiyangtse, their hometown, after Mr Penjore resigned from his job in Thimphu to work on his own as a freelance research consultant. Ms Choki is an expert in traditional textiles and she also weaves as a hobby. In Trashiyangtse the couple owns a plot of land measuring 40 m x 50 m just outside Trashiyangtse town. The plot is on a gentle slope on top of a small hill and has a beautiful view of the town to its east and the famous Chorten Kora (stupa) and the Kholong Chhu (river) to its south. There is already an access road to the plot at its lower end.
The couple wants to build a house with three bedrooms, two toilets, a kitchen, a living room, a dining room and a study which Mr Penjore intends to use as his office as well. They have learnt that Trashiyangtse is being promoted as a tourist town and a large number of tourists are expected to visit the town. Ms Choki sees this as an opportunity to make a business out of her weaving hobby. Therefore, the couple wants to include a textile showroom with a weaving area within the house for tourists. They are flexible about the design but have informed you of the special conditions set for construction of buildings in and around the town: only locally available stone and timber are to be used, at least for the building exterior, and the maximum number of floors permitted is two. They have also asked you to include any other facilities, like parking areas and toilets, that may be necessary to cater to the tourists.

1. Describe how you as an architect would approach the project and the different processes you would have to take your clients through to ensure that the project meets both the clients'' objectives and the overall development policies set for Trashiyangtse town. (15 marks)', '1. Client brief: meet the couple to understand the family''s needs (three bedrooms, two toilets, kitchen, living, dining, study/ office), the showroom and weaving business (expected visitors, display, storage, sales counter), budget, time frame and preferences; prepare a written programme with areas and relationships, and get it agreed.
2. Site study: get a survey of the plot (40 m x 50 m) with contours and boundaries; study access (road at the lower end), views (town to the east, Chorten Kora and the Kholong Chhu to the south), sun path, prevailing wind, soil and drainage, existing trees, and services (water, electricity, sewerage or septic tank).
3. Regulations: study the Trashiyangtse town plan and building rules - maximum two floors, local stone and timber for the exterior, the traditional architecture guidelines, setbacks, plot coverage and parking norms - and the rules for a commercial use (showroom) in a residential plot; check the land title and plot use.
4. Design process with the clients: concept options -> agreed concept -> schematic design -> design development (structure, services, seismic safety, materials) -> cost estimate; each stage explained with sketches/ models and approved by the clients.
5. Approvals and construction: submit drawings to the Dzongkhag/ municipal authority for building permit; prepare working drawings, specifications and BOQ; help select a contractor; supervise construction for quality, cost and time; obtain the occupancy certificate and the trade licence for the showroom.', null, '[{"point": "Brief and programme: meetings with the clients - needs of family, office, weaving showroom, tourists, budget, time; space programme with areas and relationships; future needs", "marks": 3}, {"point": "Site analysis: survey (contours, boundaries), access road at the lower end, views east (town) and south (Chorten Kora, river), sun, wind, soil, drainage, services (water, power, sewer/ septic), trees; neighbours", "marks": 3}, {"point": "Regulations and approvals: Trashiyangtse development plan/ local area rules - two floors, local stone and timber exterior, traditional architecture guidelines, setbacks, coverage, parking; land documents; Dzongkhag/ municipal approval; environmental clearance if needed; commercial (trade) licence for showroom", "marks": 4}, {"point": "Design stages with client approvals: concept, schematic design, design development, working drawings, estimates and BOQ, tender/ contractor selection, construction supervision, completion and occupancy certificate", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Design answers vary: any well-reasoned concept that meets the brief, the two-floor limit and the local stone/ timber rule earns marks. Drawings cannot be shown on screen - describe them or upload a photo of the sketch."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Architecture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2010-case2', 1, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II (question 36)
Ms Choki and her husband Mr Penjore are a middle-aged Bhutanese couple with a 23-year-old daughter who still lives with them. They recently moved to Trashiyangtse, their hometown, after Mr Penjore resigned from his job in Thimphu to work on his own as a freelance research consultant. Ms Choki is an expert in traditional textiles and she also weaves as a hobby. In Trashiyangtse the couple owns a plot of land measuring 40 m x 50 m just outside Trashiyangtse town. The plot is on a gentle slope on top of a small hill and has a beautiful view of the town to its east and the famous Chorten Kora (stupa) and the Kholong Chhu (river) to its south. There is already an access road to the plot at its lower end.
The couple wants to build a house with three bedrooms, two toilets, a kitchen, a living room, a dining room and a study which Mr Penjore intends to use as his office as well. They have learnt that Trashiyangtse is being promoted as a tourist town and a large number of tourists are expected to visit the town. Ms Choki sees this as an opportunity to make a business out of her weaving hobby. Therefore, the couple wants to include a textile showroom with a weaving area within the house for tourists. They are flexible about the design but have informed you of the special conditions set for construction of buildings in and around the town: only locally available stone and timber are to be used, at least for the building exterior, and the maximum number of floors permitted is two. They have also asked you to include any other facilities, like parking areas and toilets, that may be necessary to cater to the tourists.

2. Propose a design concept and describe why you have arrived at it. (15 marks)', 'Concept: ''a weaver''s house on the hill'' - a traditional two-storey Bhutanese house laid along the contours, with a public lower zone for visitors and a private upper zone for the family, both oriented to the views of Chorten Kora and the town.
1. Zoning: the textile showroom and weaving area are on the lower (ground) floor near the access road, with a separate visitor entrance, visitor toilets (male/ female, one accessible) and a parking area for cars and a small bus at the lower end of the plot. The weaving area opens onto a paved courtyard so tourists can watch Ms Choki weave and textiles can be displayed outdoors. Mr Penjore''s study/ office is also near the entrance so clients do not pass through the house.
2. The family''s living, dining and kitchen are on the ground floor at the upper (back) part of the plot or on the first floor, and the three bedrooms on the first floor, reached by a private entrance and stair from the uphill side, so family life is separated from the business.
3. Site response: the long side of the building follows the contours to reduce cutting; the living room, the main bedroom and a large rabsel face south towards Chorten Kora and the river and east to the town, which also gives morning and winter sun (passive solar gain). Garden terraces step down the slope.
4. Rules and identity: two floors only; stone masonry ground floor and timber-framed upper floor with rabsel and traditional windows; pitched roof with an open attic; colours and motifs inspired by textiles.
Why: this concept meets the clients'' needs (home, office and business without conflict), uses the views as an attraction for tourists, respects the town''s rules and character and is climatically sound.', null, '[{"point": "Zoning concept: public (showroom, weaving area, visitor toilets, parking) near the access road at the lower end; private (family) uphill/ upstairs with separate entrance; office with own access for clients", "marks": 5}, {"point": "Response to site: building along the contours on the gentle slope, main rooms and verandah/ rabsel facing south and east to views of Chorten Kora and town and to the sun; landscaped courtyard/ garden for display and outdoor weaving", "marks": 5}, {"point": "Response to rules and identity: two floors, local stone walls and timber rabsel/ windows, pitched roof, traditional proportions; textile theme; sustainability (passive solar, rainwater, local materials); reasons stated", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Design answers vary: any well-reasoned concept that meets the brief, the two-floor limit and the local stone/ timber rule earns marks. Drawings cannot be shown on screen - describe them or upload a photo of the sketch."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Architecture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2010-case2', 2, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II (question 36)
Ms Choki and her husband Mr Penjore are a middle-aged Bhutanese couple with a 23-year-old daughter who still lives with them. They recently moved to Trashiyangtse, their hometown, after Mr Penjore resigned from his job in Thimphu to work on his own as a freelance research consultant. Ms Choki is an expert in traditional textiles and she also weaves as a hobby. In Trashiyangtse the couple owns a plot of land measuring 40 m x 50 m just outside Trashiyangtse town. The plot is on a gentle slope on top of a small hill and has a beautiful view of the town to its east and the famous Chorten Kora (stupa) and the Kholong Chhu (river) to its south. There is already an access road to the plot at its lower end.
The couple wants to build a house with three bedrooms, two toilets, a kitchen, a living room, a dining room and a study which Mr Penjore intends to use as his office as well. They have learnt that Trashiyangtse is being promoted as a tourist town and a large number of tourists are expected to visit the town. Ms Choki sees this as an opportunity to make a business out of her weaving hobby. Therefore, the couple wants to include a textile showroom with a weaving area within the house for tourists. They are flexible about the design but have informed you of the special conditions set for construction of buildings in and around the town: only locally available stone and timber are to be used, at least for the building exterior, and the maximum number of floors permitted is two. They have also asked you to include any other facilities, like parking areas and toilets, that may be necessary to cater to the tourists.

3. Provide basic schematic design drawings (site layout, plans, elevations and sections). Do not forget to indicate the north direction. (Describe or upload your sketches.) (20 marks)', 'Expected drawings (schematic, to scale, e.g. 1:200 site and 1:100 plans):
1. Site layout: the 40 m x 50 m plot with contours falling towards the access road at the lower end; parking for about 4-6 cars and a small bus near the road; a paved visitor path to the showroom entrance and courtyard; the building placed along the contours in the middle of the plot with garden terraces in front (south) and the private entrance on the uphill side; septic tank and soak pit downhill away from the house; arrows marking views to Chorten Kora and the Kholong Chhu (south) and the town (east); north point and scale.
2. Ground floor plan: showroom (about 40-50 m2) with display walls, sales counter and storage; weaving area opening onto the courtyard; visitor toilets; office/ study with its own door; family kitchen, dining and living at the back or upper level; stair to the first floor.
3. First floor plan: three bedrooms (one with attached toilet), a second toilet, family sitting area with the rabsel facing south; altar room if desired.
4. Elevations (south and east): stone masonry ground floor with small timber windows, timber upper floor with a large rabsel, traditional cornice and pitched roof with an open attic; overall two floors.
5. Section through the slope: stepped floor levels following the ground, retaining walls where cut, ceiling heights, roof structure and attic.
Marks go to clear, labelled drawings that match the concept, meet the brief and the town rules, and show the north direction.', null, '[{"point": "Site layout: plot 40 m x 50 m, contours, access road at lower end, parking, visitor path and entrance, private entrance, building footprint along contours, courtyard, garden terraces, septic tank/ soak pit, views to east and south, north point, scale", "marks": 6}, {"point": "Floor plans: ground - showroom, weaving area, visitor toilets, office, (kitchen/ dining/ living); first - bedrooms, toilets, family areas; stair, circulation, dimensions/ areas reasonable", "marks": 6}, {"point": "Elevations: traditional two-storey form, stone ground floor, timber upper floor with rabsel, pitched roof with attic, proportions", "marks": 4}, {"point": "Section through the slope showing floor levels, stepping/ retaining, roof and attic; clarity, labels, north arrow", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Design answers vary: any well-reasoned concept that meets the brief, the two-floor limit and the local stone/ timber rule earns marks. Drawings cannot be shown on screen - describe them or upload a photo of the sketch."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, Architecture", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-arch2010-case2', 3, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A brick is usually laid with its frog facing upwards mainly so that the frog', null, 'The frog filled with mortar forms a key with the course above, improving bond and resistance to shear; it also reduces weight and marks the maker.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'makes the brick lighter to fire', false, 1), ('B', 'drains rainwater out of the wall', false, 2), ('C', 'fills with mortar and forms a key that bonds the bricks', true, 3), ('D', 'reduces the strength of the wall', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under IS 456:2000, the minimum grade of concrete permitted for reinforced concrete work under ''mild'' exposure is', null, 'IS 456:2000 Table 5 sets M20 as the minimum grade for reinforced concrete (mild exposure); M15 is allowed only for plain concrete.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'M30', false, 1), ('B', 'M20', true, 2), ('C', 'M10', false, 3), ('D', 'M15', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to Vitruvius, good architecture must have three qualities. They are', null, 'Vitruvius'' ''De Architectura'' names firmitas (firmness/ durability), utilitas (commodity/ usefulness) and venustas (delight/ beauty).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'mass, rhythm and colour', false, 1), ('B', 'firmness, commodity and delight', true, 2), ('C', 'light, space and order', false, 3), ('D', 'form, function and cost', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The broad band of red-ochre paint running below the roof of dzongs, lhakhangs and goendeys in Bhutan, marking them as religious buildings, is called', null, 'The kemar (khemar) is the red-ochre band below the roof that marks religious and important buildings; ordinary houses do not use it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bhangkhim', false, 1), ('B', 'Jabtho', false, 2), ('C', 'Rabsel', false, 3), ('D', 'Kemar', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a traditional Bhutanese farmhouse, the family shrine room (choesham) is usually placed', null, 'The choesham, the most sacred room, is placed on the upper living floor in the best room; the ground floor is used for animals and storage, reflecting the hierarchy of purity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'on the ground floor next to the cattle shed', false, 1), ('B', 'in a separate hut outside the house', false, 2), ('C', 'on the upper living floor, in the best and cleanest room', true, 3), ('D', 'beside the kitchen hearth', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a pitched roof, the horizontal members that rest on the principal rafters or trusses and support the common rafters or roof sheeting are called', null, 'Purlins span between trusses (or gable walls) and carry the common rafters or sheeting; the wall plate is the timber on top of the wall.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Struts', false, 1), ('B', 'Purlins', true, 2), ('C', 'Wall plates', false, 3), ('D', 'Ties', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which soil is most suitable for rammed-earth walls?', null, 'A well-graded soil with gravel, sand and a moderate clay content compacts densely and shrinks little; pure clay shrinks and cracks, sand has no binder and topsoil rots.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Clean, single-sized sand', false, 1), ('B', 'A well-graded sandy-gravelly soil with some clay as binder', true, 2), ('C', 'Organic top soil rich in humus', false, 3), ('D', 'Pure fat clay', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Traditional Bhutanese timber construction, such as the rabsel and roof frames, is assembled mainly by', null, 'Bhutanese carpenters use mortise-and-tenon and other interlocking joints held with wooden pegs; no nails or iron are used, so buildings can be dismantled and repaired.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'architecture'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Architecture): BCSE 2010, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'architecture'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'interlocking joints and wooden pegs, without nails', true, 1), ('B', 'welded steel connectors', false, 2), ('C', 'steel nails and bolts', false, 3), ('D', 'glue and screws', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
commit;

-- ME Paper III (Technical, Geology): BCSE 2021, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'geology', 'Geology' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'geology') is null then raise exception 'unknown specialisation geology'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Geologic principle that states that the physical, chemical and biological laws that operate today were also operated in the geologic past is known as', null, 'Uniformitarianism (Hutton, Lyell): the same natural laws and processes operating today operated in the past - ''the present is the key to the past''.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Original Horizontality', false, 1), ('B', 'Lateral Continuity', false, 2), ('C', 'Uniformitarianism', true, 3), ('D', 'Superposition', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The property of mineral’s toughness or its resistance to breaking or deforming is called', null, 'Tenacity is a mineral''s resistance to breaking, bending or deforming (brittle, malleable, sectile, flexible, elastic).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fracture', false, 1), ('B', 'Hardness', false, 2), ('C', 'Cleavage', false, 3), ('D', 'Tenacity', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT a common rock-forming mineral?', null, 'Kyanite is a metamorphic index mineral, not a common rock-forming mineral; orthoclase, albite and hornblende are.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Orthoclase', false, 1), ('B', 'Kyanite', true, 2), ('C', 'Albite', false, 3), ('D', 'Hornblende', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An extrusive equivalent of granite is', null, 'Rhyolite is the fine-grained volcanic (extrusive) rock with granite''s composition.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Granite gneiss', false, 1), ('B', 'Monzogranite', false, 2), ('C', 'Granodiorite', false, 3), ('D', 'Rhyolite', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT a principal ore of copper?', null, 'Cassiterite (SnO2) is the ore of tin; chalcopyrite, chalcocite and bornite are copper ores.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chalcocite', false, 1), ('B', 'Bornite', false, 2), ('C', 'Cassiterite', true, 3), ('D', 'Chalcopyrite', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Metal ore commonly occur as banded sedimentary formation is called', null, 'Banded iron formations are chemical sedimentary iron ores of magnetite and hematite bands with chert.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Magnetite', true, 1), ('B', 'Bauxite', false, 2), ('C', 'Molybdenite', false, 3), ('D', 'Sphalerite', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Host rock of diamond is known as', null, 'Diamonds are brought up from the mantle in kimberlite (and lamproite) pipes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Andesite', false, 1), ('B', 'Kimberlite', true, 2), ('C', 'Pegmatite', false, 3), ('D', 'Basalt', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A weathered bedrock which still retains the original lithic fabric is called', null, 'Saprolite is chemically weathered bedrock that still keeps the original rock fabric (texture and structure).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Colluvium', false, 1), ('B', 'Regolith', false, 2), ('C', 'Pedolith', false, 3), ('D', 'Saprolite', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which slope condition is likely to experience higher probability of slope failure?', null, 'When the slope faces the same way as the bedding and is as steep as the dip, beds are parallel to the slope (dip slope) and slide easily once undercut.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Topographic slope in different direction but with lower slope amount than dip of bedrock.', false, 1), ('B', 'Topographic slope in same direction and with same slope amount as dip of bedrock.', true, 2), ('C', 'Topographic slope in different direction but with same slope amount as dip of bedrock.', false, 3), ('D', 'Topographic slope in same direction but with lower slope amount than dip of bedrock.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The dipping rock units between the crest of an anticline and the trough of a syncline is called', null, 'The limb is the part of a fold between the hinge of an anticline and the hinge of the adjacent syncline.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Limb', true, 1), ('B', 'Lineation', false, 2), ('C', 'Fold axis', false, 3), ('D', 'Plunge', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The location where Earth’s Magnetic field dips vertically into the Earth is known as', null, 'At the magnetic north (dip) pole the field lines point vertically into the Earth (inclination 90°).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Equator', false, 1), ('B', 'Magnetic North', true, 2), ('C', 'Tropic of Cancer', false, 3), ('D', 'True North', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Thrust Fault is related to', null, 'Thrust (low-angle reverse) faults form under horizontal compression.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Shear Stress Regime.', false, 1), ('B', 'Tensional Stress Regime.', false, 2), ('C', 'None of the above', false, 3), ('D', 'Compressional Stress Regime.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is a type of coal?', null, 'Lignite (brown coal) is a low-rank coal; illite, smectite and kaolin are clay minerals.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Smectite', false, 1), ('B', 'Kaolin', false, 2), ('C', 'Lignite', true, 3), ('D', 'Illite', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following scale of mapping is recommended in exploration to prove reserve and grade of a mineral deposit/', null, 'Proving reserves and grade needs detailed deposit-scale mapping, e.g. 1:1000-1:2000.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1:50000', false, 1), ('B', '1:25000', false, 2), ('C', '1:1000', true, 3), ('D', '1:100000', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '_________________ is the softest mineral among the following minerals.', null, 'Mohs hardness: fluorite 4, apatite 5, orthoclase 6, quartz 7 - fluorite is the softest.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Orthoclase', false, 1), ('B', 'Apatite', false, 2), ('C', 'Quartz', false, 3), ('D', 'Fluorite', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The attitude of bed N45°W/30°SW can be represented by azimuth dip and dip direction as', null, 'Strike N45°W = 315°; dip towards SW means dip direction 315° - 90° = 225°; so 30/225.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '30/135', false, 1), ('B', '30/315', false, 2), ('C', '30/045', false, 3), ('D', '30/225', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which type of evaporite mineral deposit is found in Bhutan?', null, 'Gypsum is mined in Bhutan (Khothakpa, Pema Gatshel); marble and shale are not evaporites and no halite deposits are known.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Shale', false, 1), ('B', 'Gypsum', true, 2), ('C', 'Marble', false, 3), ('D', 'Halite', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'South Tibetan Detachment (STD) between GHS and Tethyan Himalayan Zone is a', null, 'The South Tibetan Detachment is a north-dipping low-angle normal fault system (extensional) above the Greater Himalaya.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Normal Fault', true, 1), ('B', 'Reverse Fault', false, 2), ('C', 'Thrust Fault', false, 3), ('D', 'Unconformity', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which Formation in Bhutan is known for graphite deposit?', null, 'Graphite occurs as graphite schist in the Paro Formation (e.g. Khepchishi hill, Chele La, Haa).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Paro Formation', true, 1), ('B', 'Chekha Formation', false, 2), ('C', 'Gondwana Formation', false, 3), ('D', 'Phuentsholing Formation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Kaktang Thrust separates', null, 'The Kakhtang Thrust lies within the Greater Himalayan Sequence, placing structurally higher GHS rocks over structurally lower GHS.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tethyan Himalayan Zone from GHS', false, 1), ('B', 'Structurally-Lower GHS from Structurally-Higher GHS', true, 2), ('C', 'Tethyan Himalayan Zone from LHS', false, 3), ('D', 'Structurally-Lower LHS from Structurally-Higher LHS', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In Bhutan, highest metamorphic grade or granulite facies of rocks are found in', null, 'The highest-grade rocks (upper amphibolite to granulite facies, with migmatites and leucogranites) are in the Greater Himalayan Sequence.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tethyan Himalayan Zone', false, 1), ('B', 'Sub-Himalayan Zone', false, 2), ('C', 'LHS', false, 3), ('D', 'GHS', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Fossiliferous limestones are found in', null, 'Fossiliferous limestones occur in the weakly metamorphosed Paleozoic-Mesozoic sediments of the Tethyan Himalayan Zone.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Gondwana Formation', false, 1), ('B', 'LHS', false, 2), ('C', 'Tethyan Himalayan Zone', true, 3), ('D', 'GHS', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the geological hazards in Bhutan is commonly triggered by heavy precipitation?', null, 'Most landslides in Bhutan are triggered by intense or prolonged monsoon rainfall.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Landslide Dammed Outburst Floods', false, 1), ('B', 'Landslides', true, 2), ('C', 'Earthquakes', false, 3), ('D', 'Glacial Lake Outburst Floods', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Discuss two forces which drive geological processes with examples. (5 marks)', 'Geological processes are driven by two main forces (energy sources).
1. Internal (endogenic) forces come from the Earth''s internal heat - heat left from the planet''s formation and heat produced by radioactive decay of uranium, thorium and potassium. This heat drives mantle convection, which moves lithospheric plates (plate tectonics). Examples: collision of the Indian and Eurasian plates building the Himalaya by folding and thrusting; earthquakes along faults such as the Main Frontal Thrust; volcanism and magmatism at plate boundaries and hotspots; regional metamorphism; and uplift of land.
2. External (exogenic) forces come from solar energy, which drives the atmosphere and the water cycle, acting together with gravity at the surface. Examples: physical and chemical weathering of rocks; erosion and transport by rivers, glaciers, wind and waves; mass movements such as landslides and rockfalls under gravity; deposition of sediments in valleys, lakes and the sea and their lithification into sedimentary rocks.
Internal forces build relief (constructive), while external forces wear it down (destructive and levelling); together they drive the rock cycle.', null, '[{"point": "Internal (endogenic) force: Earth''s internal heat (radioactive decay, primordial heat) driving mantle convection and plate tectonics", "marks": 1.5}, {"point": "Examples: mountain building/ folding and faulting (Himalaya), earthquakes, volcanism, metamorphism, magmatism", "marks": 1}, {"point": "External (exogenic) force: solar energy driving the atmosphere and water cycle, acting with gravity", "marks": 1.5}, {"point": "Examples: weathering, erosion and transport by rivers, glaciers, wind, mass movement (landslides), deposition and formation of sedimentary rocks", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Briefly explain about Tethyan Himalayan Zone such as age range, spatial distribution, stratigraphic zone thickness, rock types and its petrogenesis, and mineral resources. (5 marks)', 'The Tethyan Himalayan Zone (Tethyan Himalayan Sequence) is the uppermost tectonic unit of the Himalaya, separated from the Greater Himalayan Sequence below by the South Tibetan Detachment (a normal fault system).
Age range: Neoproterozoic to Mesozoic sediments (Cambrian to Cretaceous in most of the Himalaya, locally up to Eocene); in Bhutan the sequence starts with the Neoproterozoic-Cambrian Chekha Formation and includes Paleozoic and Mesozoic units.
Spatial distribution: it forms the northernmost belt along the border with Tibet, and in Bhutan is also preserved as large outliers (klippen or synformal remnants) resting on the Greater Himalaya, for example in the Tang Chu/ Bumthang area of central Bhutan and around Lingshi in the north-west.
Thickness: a thick sedimentary pile of several kilometres (up to about 10 km in the Himalaya as a whole).
Rock types and petrogenesis: quartzite and sandstone, shale, slate and phyllite, limestone (often fossiliferous) and dolomite, with marble and schist near the base where metamorphism was higher. They were deposited in shallow-marine to shelf environments on the passive northern margin of the Indian plate facing the Tethys Ocean, and were folded, thrust and weakly metamorphosed (low grade) during the India-Asia collision; the fossils preserve their ages.
Mineral resources: mainly carbonate rocks - limestone, dolomite and marble - and building stone; minor base-metal occurrences are reported. Remote, high and protected locations limit exploitation.', null, '[{"point": "Age range: Neoproterozoic/ Cambrian to Mesozoic (Cretaceous; Eocene in the wider Himalaya)", "marks": 1}, {"point": "Spatial distribution: northernmost zone above the South Tibetan Detachment along the northern border; outliers (klippen/ synforms) on the Greater Himalaya in central and western Bhutan (e.g. Tang Chu/ Bumthang, Lingshi)", "marks": 1}, {"point": "Thickness: a thick sedimentary pile, several kilometres (up to about 10 km across the Himalaya)", "marks": 1}, {"point": "Rock types and petrogenesis: sandstone/ quartzite, shale/ slate, phyllite, limestone (fossiliferous), dolomite, marble at the base (Chekha Formation); deposited on the passive northern margin of the Indian plate in the Tethys Ocean, weakly metamorphosed during Himalayan collision", "marks": 1.5}, {"point": "Mineral resources: limestone, dolomite, marble/ building stone; minor base metals and others reported", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Briefly discuss Policies and Laws that govern Geoscience and Mining Sector in Bhutan. (5 marks)', 'The geoscience and mining sector in Bhutan (as at 2021) is governed by:
1. The Constitution of the Kingdom of Bhutan (2008): Article 1 vests rights over mineral resources in the State, to be regulated by law; Article 5 requires protection of the environment and at least 60% forest cover, which mining must respect.
2. The Mines and Minerals Management Act 1995: the main law; the State owns all minerals; it provides for licences for exploration and mining leases, royalties and fees, environmental protection, mine reclamation and safety, and gives the Department of Geology and Mines (Ministry of Economic Affairs) the role of regulator.
3. The Mines and Minerals Management Regulations 2002 (with later amendments): detailed procedures for applications, exploration licences, mining leases, royalty and mineral rent, mine plans, environmental restoration and closure, inspection, safety and penalties.
4. The Mineral Development Policy 2017: aims at sustainable, equitable and efficient use of minerals; strategic minerals (e.g. coal, gypsum, dolomite, limestone, graphite) to be developed by state-owned enterprises; value addition within the country; benefit sharing with communities; and environmental safeguards.
5. Related laws: the National Environment Protection Act 2007 and the Environmental Assessment Act 2000 (environmental clearance and EIA for mines and quarries, with the National Environment Commission); the Forest and Nature Conservation Act 1995 (forestry clearance); the Land Act 2007 (lease of state land); the Water Act 2011; the Waste Prevention and Management Act 2009; and labour and occupational safety rules. Geoscience work is also guided by DGM standards and guidelines for exploration, geological mapping and hazard assessment. (The mining law has since been under revision; candidates should state the law in force at the time of answering.)', null, '[{"point": "Constitution: mineral resources vest in the State (Article 1); environment and 60% forest cover (Article 5)", "marks": 1}, {"point": "Mines and Minerals Management Act 1995 and Mines and Minerals Management Regulations 2002: licences for exploration and mining, leases, royalties, mine closure and reclamation, safety; administered by the Department of Geology and Mines", "marks": 1.5}, {"point": "Mineral Development Policy 2017: strategic minerals to state-owned enterprises, value addition, sustainable and equitable use, environment and community benefits", "marks": 1}, {"point": "Related environmental and land laws: National Environment Protection Act 2007, Environmental Assessment Act 2000 (environmental clearance), Forest and Nature Conservation Act, Land Act 2007, Water Act 2011, Waste Prevention and Management Act 2009; local government and community consultation", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain Prospecting and Exploration. (5 marks)', 'Prospecting is the first stage in the search for minerals: the systematic search of a relatively large area for signs that a mineral deposit may exist. It uses regional and reconnaissance geological mapping (e.g. 1:50,000-1:25,000), study of old reports and workings, satellite imagery, panning and stream-sediment and soil geochemical sampling, examination of outcrops, float, gossans and alteration zones, and reconnaissance geophysics. It is relatively cheap, covers large areas and ends with the identification of promising targets (prospects).
Exploration is the detailed investigation of a prospect to find out whether it is a deposit worth mining. It establishes the size, shape, depth, grade, quality and continuity of the mineralisation by detailed topographic survey and geological mapping (1:5,000-1:1,000), pitting and trenching, systematic channel and core sampling with assays, detailed geophysics, drilling on a planned grid, mineralogical and beneficiation tests and reserve/ resource estimation (e.g. under UNFC or JORC as inferred, indicated and measured). It is more costly and ends with a resource estimate and feasibility study on which mining decisions are based.
In short, prospecting finds where a deposit may be; exploration proves how much is there and whether it can be mined economically.', null, '[{"point": "Prospecting: first stage - searching a large area for signs of mineralisation (outcrops, float, gossans, alteration, old workings), with regional mapping, stream sediment/ soil geochemistry, remote sensing and reconnaissance geophysics", "marks": 2}, {"point": "Exploration: detailed investigation of a prospect to establish size, shape, grade, quality and continuity of a deposit - detailed mapping (1:1000-1:2000), pitting, trenching, drilling, systematic sampling and assay, geophysics, beneficiation tests", "marks": 2}, {"point": "Outcome/ difference: prospecting finds targets (low cost, large area); exploration proves resources/ reserves (UNFC/ JORC categories) for feasibility and mining decisions", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Bhutan Himalaya is blessed with huge geological potential of construction material resources. The demand for construction materials (stones and aggregates) from our neighbouring countries like India and Bangladesh are significant. Considering its economic potential, the Ministry of Economic Affairs has identified prospective stone quarry sites of quartzite and amphibolite within Daling-Shumar Group in southern Bhutan.
You are assigned as Team Leader to conduct detailed geological assessment of a prospective stone quarry site at Kamji area under Geling Gewog, Chhukha Dzongkhag.
Write a geological report for the detailed assessment works carried out. The report must be written based on detailed geological map, cross-sections, geotechnical and geochemical assay results. Other important components to include are large-scale geological map, cross-sections, table of content, acknowledgement, appendices, figures, field pictures, tables etc.
The following information can be used to write the report.
1. Introduction: background including literature review, desktop planning and purpose of the study; concise description of the study area including locations, accessibility, topography, drainage, climate, flora and fauna. The study area is within the subtropical zone.
2. Geological setting - Regional geology: the study area is within the Daling-Shumar Group. Local geology: Quartzite - closely jointed, some are milky white with a possibility of ferro-silicon grade; thickness 100 to 200 m; strike variable but dominantly NW-SE, average dip 45°, dip direction variable but dominantly NE. Amphibolite - widely jointed, occurs as sills within quartzite bands; thickness 15 to 20 m; strike and dip similar to the quartzite.
3. Detailed geological assessment (methodology and results): topographical survey and geological mapping at a large scale; pitting and trenching (decide their numbers and spacing based on the scope of work and the scale of mapping); diamond drilling (decide whether it is required based on the nature of the deposit; if required, decide the number and spacing of boreholes based on the characteristics of the target rocks, scope of work and scale of mapping; if not required, justify why); sampling of target rocks for different geotechnical tests for their use in various civil engineering works; decide whether geochemical analysis of the samples is required and define its purpose (if not required, justify why); construction of a detailed geological map containing structural data, rock types, location of pits, trenches, boreholes (if any), samples or sampling lines and cross-section lines, with all mandatory map elements (scale bar, legend, title etc.); construction of geological cross-sections; calculation of the geological (proven) reserve by the cross-sectional method, taking the specific gravity of quartzite and amphibolite as 2.65 and 2.85 respectively.
4. Conclusions and recommendations.

Report section 1: Introduction. (5 marks)', 'Background: Bhutan has large resources of construction stone, and demand for stone and aggregates from India and Bangladesh is significant; the Ministry of Economic Affairs has identified prospective quartzite and amphibolite quarry sites in the Daling-Shumar Group of southern Bhutan. Literature review: regional geological maps and reports (Gansser 1983; GSI and Department of Geology and Mines mapping; Long et al. 2011) describe the Daling-Shumar Group. Desktop planning: satellite imagery, topographic sheets and the DEM were studied to plan traverses, pits, trenches and boreholes. Purpose: to map the deposit in detail, characterise the rocks for use as construction material (and possible ferro-silicon grade quartzite), estimate the proven reserve and recommend whether a quarry can be developed. Study area: Kamji area, Geling Gewog, Chhukha Dzongkhag, reached by road from the Phuentsholing-Thimphu highway (distance to be stated); steep hill slopes drained by small streams flowing to the main river; subtropical climate with hot, wet summers and heavy monsoon rain; subtropical broadleaf forest with associated wildlife.', null, '[{"point": "Background and literature: demand for stones/ aggregates in India and Bangladesh, MoEA identification of quartzite/ amphibolite sites in the Daling-Shumar Group, previous work (GSI/ DGM maps); desktop planning (imagery, toposheets)", "marks": 2}, {"point": "Purpose/ objectives and study area: location (Kamji, Geling Gewog, Chhukha), access, topography, drainage, subtropical climate, flora and fauna", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show.", "Site facts beyond the case text (section areas, dimensions, test values, tonnages) are illustrative assumptions in the model answer."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geo2021-case1', 1, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Bhutan Himalaya is blessed with huge geological potential of construction material resources. The demand for construction materials (stones and aggregates) from our neighbouring countries like India and Bangladesh are significant. Considering its economic potential, the Ministry of Economic Affairs has identified prospective stone quarry sites of quartzite and amphibolite within Daling-Shumar Group in southern Bhutan.
You are assigned as Team Leader to conduct detailed geological assessment of a prospective stone quarry site at Kamji area under Geling Gewog, Chhukha Dzongkhag.
Write a geological report for the detailed assessment works carried out. The report must be written based on detailed geological map, cross-sections, geotechnical and geochemical assay results. Other important components to include are large-scale geological map, cross-sections, table of content, acknowledgement, appendices, figures, field pictures, tables etc.
The following information can be used to write the report.
1. Introduction: background including literature review, desktop planning and purpose of the study; concise description of the study area including locations, accessibility, topography, drainage, climate, flora and fauna. The study area is within the subtropical zone.
2. Geological setting - Regional geology: the study area is within the Daling-Shumar Group. Local geology: Quartzite - closely jointed, some are milky white with a possibility of ferro-silicon grade; thickness 100 to 200 m; strike variable but dominantly NW-SE, average dip 45°, dip direction variable but dominantly NE. Amphibolite - widely jointed, occurs as sills within quartzite bands; thickness 15 to 20 m; strike and dip similar to the quartzite.
3. Detailed geological assessment (methodology and results): topographical survey and geological mapping at a large scale; pitting and trenching (decide their numbers and spacing based on the scope of work and the scale of mapping); diamond drilling (decide whether it is required based on the nature of the deposit; if required, decide the number and spacing of boreholes based on the characteristics of the target rocks, scope of work and scale of mapping; if not required, justify why); sampling of target rocks for different geotechnical tests for their use in various civil engineering works; decide whether geochemical analysis of the samples is required and define its purpose (if not required, justify why); construction of a detailed geological map containing structural data, rock types, location of pits, trenches, boreholes (if any), samples or sampling lines and cross-section lines, with all mandatory map elements (scale bar, legend, title etc.); construction of geological cross-sections; calculation of the geological (proven) reserve by the cross-sectional method, taking the specific gravity of quartzite and amphibolite as 2.65 and 2.85 respectively.
4. Conclusions and recommendations.

Report section 2: Geological Setting. (5 marks)', 'Regional geology: Bhutan is divided from south to north into the Sub-Himalaya (Siwaliks), Lesser Himalaya, Greater Himalaya and Tethyan Himalaya, separated by the MFT, MBT, MCT and the South Tibetan Detachment. The study area lies in the Lesser Himalaya, in the Proterozoic Daling-Shumar Group: the Shumar Formation of quartzite with phyllite and metabasic (amphibolite) bodies, and the overlying Daling Formation of phyllite and schist, metamorphosed to greenschist-lower amphibolite facies and folded and thrust during the Himalayan collision.
Local geology: the deposit consists of quartzite, closely jointed, white to grey, with some milky white bands that may be of ferro-silicon grade, 100-200 m thick, striking dominantly NW-SE and dipping on average 45° to the NE (attitude locally variable). Amphibolite occurs as sills within the quartzite, dark green to black, medium grained, widely jointed, 15-20 m thick, with the same strike and dip as the quartzite. Thin soil and colluvium cover the lower slopes.', null, '[{"point": "Regional geology: Lesser Himalayan zone; Daling-Shumar Group (Shumar Formation quartzite, Daling Formation phyllite/ schist), position relative to the MBT and MCT, Proterozoic age, low-grade metamorphism", "marks": 2}, {"point": "Local geology: quartzite (closely jointed, milky white bands, 100-200 m thick, NW-SE strike, 45° NE dip) with amphibolite sills (widely jointed, 15-20 m, same attitude); soil cover and structures", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show.", "Site facts beyond the case text (section areas, dimensions, test values, tonnages) are illustrative assumptions in the model answer."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geo2021-case1', 2, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Bhutan Himalaya is blessed with huge geological potential of construction material resources. The demand for construction materials (stones and aggregates) from our neighbouring countries like India and Bangladesh are significant. Considering its economic potential, the Ministry of Economic Affairs has identified prospective stone quarry sites of quartzite and amphibolite within Daling-Shumar Group in southern Bhutan.
You are assigned as Team Leader to conduct detailed geological assessment of a prospective stone quarry site at Kamji area under Geling Gewog, Chhukha Dzongkhag.
Write a geological report for the detailed assessment works carried out. The report must be written based on detailed geological map, cross-sections, geotechnical and geochemical assay results. Other important components to include are large-scale geological map, cross-sections, table of content, acknowledgement, appendices, figures, field pictures, tables etc.
The following information can be used to write the report.
1. Introduction: background including literature review, desktop planning and purpose of the study; concise description of the study area including locations, accessibility, topography, drainage, climate, flora and fauna. The study area is within the subtropical zone.
2. Geological setting - Regional geology: the study area is within the Daling-Shumar Group. Local geology: Quartzite - closely jointed, some are milky white with a possibility of ferro-silicon grade; thickness 100 to 200 m; strike variable but dominantly NW-SE, average dip 45°, dip direction variable but dominantly NE. Amphibolite - widely jointed, occurs as sills within quartzite bands; thickness 15 to 20 m; strike and dip similar to the quartzite.
3. Detailed geological assessment (methodology and results): topographical survey and geological mapping at a large scale; pitting and trenching (decide their numbers and spacing based on the scope of work and the scale of mapping); diamond drilling (decide whether it is required based on the nature of the deposit; if required, decide the number and spacing of boreholes based on the characteristics of the target rocks, scope of work and scale of mapping; if not required, justify why); sampling of target rocks for different geotechnical tests for their use in various civil engineering works; decide whether geochemical analysis of the samples is required and define its purpose (if not required, justify why); construction of a detailed geological map containing structural data, rock types, location of pits, trenches, boreholes (if any), samples or sampling lines and cross-section lines, with all mandatory map elements (scale bar, legend, title etc.); construction of geological cross-sections; calculation of the geological (proven) reserve by the cross-sectional method, taking the specific gravity of quartzite and amphibolite as 2.65 and 2.85 respectively.
4. Conclusions and recommendations.

Report section 3: Materials and Methods. (10 marks)', '1. Topographic survey with total station/ DGPS (or drone photogrammetry) to make a 1:1000 contour base map of the lease area.
2. Detailed geological mapping at 1:1000 along traverses about 25 m apart across the NW-SE strike, recording lithology, contacts, foliation and bedding (strike/ dip), joint sets (orientation, spacing, aperture), weathering and overburden.
3. Pitting and trenching: trenches across strike at about 50 m intervals along the deposit (e.g. 6-8 trenches over 300-400 m strike length) to expose contacts and the amphibolite sills; pits at about 50 m spacing where soil cover is thick, to measure overburden thickness.
4. Diamond drilling: a building-stone deposit of thick, uniform, well-exposed quartzite needs much less drilling than a metallic ore. A few inclined holes (e.g. 3-4 holes, one or two per main section line about 100 m apart, 40-60 m deep, drilled to the SW to cut the NE-dipping beds) are justified to prove continuity and quality at depth, the thickness of the amphibolite sills, depth of weathering and joint frequency (RQD) for the proven reserve. (If exposure on steep slopes proves the full quarry depth, drilling can be reduced, with the justification stated.)
5. Sampling for geotechnical tests: fresh rock and core samples from each rock type for specific gravity and water absorption, aggregate crushing value, aggregate impact value, Los Angeles abrasion value, soundness, uniaxial compressive strength, flakiness and elongation indices, and alkali-silica reactivity, following IS/ BS/ ASTM methods, to judge suitability for concrete, road and rail ballast and riprap.
6. Geochemical analysis: required for the milky white quartzite to check ferro-silicon grade (SiO2 content, about 97-98% or more, and low Fe2O3, Al2O3, CaO, P and S) and useful for aggregates to detect deleterious constituents (sulphides, reactive silica); channel and core samples analysed by XRF or wet chemistry, with QA/QC (duplicates, blanks, standards). For the amphibolite, geochemistry is not essential as it is used only as stone; petrography is sufficient.
7. Compilation in GIS: geological map, cross-sections, and reserve calculation.', null, '[{"point": "Topographic survey (total station/ DGPS/ drone) and large-scale geological mapping (1:1000-1:2000) along traverses across strike", "marks": 2}, {"point": "Pitting and trenching: numbers and spacing decided and justified (e.g. trenches across strike every 50 m, pits where cover is thick)", "marks": 2}, {"point": "Diamond drilling: decision with justification (e.g. a few inclined holes on section lines to prove depth continuity, jointing and weathering, or not required where outcrop and quarry depth are well exposed)", "marks": 2}, {"point": "Sampling for geotechnical tests (specific gravity, water absorption, aggregate crushing/ impact values, Los Angeles abrasion, soundness, UCS, flakiness, alkali-silica reactivity)", "marks": 2}, {"point": "Geochemical analysis: decision and purpose (SiO2, Fe2O3, Al2O3, etc. for ferro-silicon grade quartzite; deleterious constituents) and QA/QC", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show.", "Site facts beyond the case text (section areas, dimensions, test values, tonnages) are illustrative assumptions in the model answer."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geo2021-case1', 3, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Bhutan Himalaya is blessed with huge geological potential of construction material resources. The demand for construction materials (stones and aggregates) from our neighbouring countries like India and Bangladesh are significant. Considering its economic potential, the Ministry of Economic Affairs has identified prospective stone quarry sites of quartzite and amphibolite within Daling-Shumar Group in southern Bhutan.
You are assigned as Team Leader to conduct detailed geological assessment of a prospective stone quarry site at Kamji area under Geling Gewog, Chhukha Dzongkhag.
Write a geological report for the detailed assessment works carried out. The report must be written based on detailed geological map, cross-sections, geotechnical and geochemical assay results. Other important components to include are large-scale geological map, cross-sections, table of content, acknowledgement, appendices, figures, field pictures, tables etc.
The following information can be used to write the report.
1. Introduction: background including literature review, desktop planning and purpose of the study; concise description of the study area including locations, accessibility, topography, drainage, climate, flora and fauna. The study area is within the subtropical zone.
2. Geological setting - Regional geology: the study area is within the Daling-Shumar Group. Local geology: Quartzite - closely jointed, some are milky white with a possibility of ferro-silicon grade; thickness 100 to 200 m; strike variable but dominantly NW-SE, average dip 45°, dip direction variable but dominantly NE. Amphibolite - widely jointed, occurs as sills within quartzite bands; thickness 15 to 20 m; strike and dip similar to the quartzite.
3. Detailed geological assessment (methodology and results): topographical survey and geological mapping at a large scale; pitting and trenching (decide their numbers and spacing based on the scope of work and the scale of mapping); diamond drilling (decide whether it is required based on the nature of the deposit; if required, decide the number and spacing of boreholes based on the characteristics of the target rocks, scope of work and scale of mapping; if not required, justify why); sampling of target rocks for different geotechnical tests for their use in various civil engineering works; decide whether geochemical analysis of the samples is required and define its purpose (if not required, justify why); construction of a detailed geological map containing structural data, rock types, location of pits, trenches, boreholes (if any), samples or sampling lines and cross-section lines, with all mandatory map elements (scale bar, legend, title etc.); construction of geological cross-sections; calculation of the geological (proven) reserve by the cross-sectional method, taking the specific gravity of quartzite and amphibolite as 2.65 and 2.85 respectively.
4. Conclusions and recommendations.

Report section 4: Results and Discussions. (20 marks)', 'Geological map (sketch, drawing answer): a 1:1000 map with title, scale bar, north arrow, legend, grid coordinates, the quartzite unit and the amphibolite sills, strike and dip symbols (NW-SE strike, 45° NE dip) and joint symbols, soil cover, pits (P1, P2 ...), trenches (T1, T2 ...), boreholes, sample locations and cross-section lines A-A'', B-B'' ... drawn perpendicular to strike (NE-SW).
Cross-sections: drawn along the section lines, showing the hill topography, overburden, quartzite beds dipping 45° NE with one or more amphibolite sills parallel to them, borehole traces with logs, the weathered zone and the planned quarry floor and benches.
Results (illustrative): quartzite - hard, fresh, fine to medium grained, closely jointed (blocky), giving aggregate; amphibolite - massive, widely jointed, suitable for dimension stone, riprap and aggregate. Geotechnical results compared with specifications for concrete and road aggregate, for example aggregate impact and crushing values below 30%, Los Angeles abrasion below 30-40%, water absorption below 2%, specific gravity 2.6-2.9, sound and non-reactive - indicating good construction material. Geochemistry of the milky white quartzite (e.g. SiO2 above about 97%, low iron and alumina) would show whether part of it is of ferro-silicon grade and should be mined separately.
Reserve by the cross-sectional method: on each section, the area of each rock type above the planned quarry floor is measured; volume = area x distance of influence (half the distance to the neighbouring sections on each side); tonnage = volume x specific gravity. Illustrative example (assumed figures): four sections 50 m apart over 200 m strike length; average quartzite area per section 6,000 m² -> volume 6,000 x 200 = 1,200,000 m³ -> 1,200,000 x 2.65 = 3.18 million tonnes; average amphibolite area 700 m² -> 140,000 m³ x 2.85 = 0.40 million tonnes. Total proven geological reserve about 3.6 million tonnes, from which overburden, weathered rock and pillars/ safety benches are deducted to get the mineable reserve.
Discussion: the deposit is large and accessible; close jointing of quartzite reduces block size (suits aggregate, not dimension stone); the dip of 45° NE means quarry faces on the SW side would be dip slopes - bench design and slope stability must consider joint and bedding orientation; drainage and dust control are needed.', null, '[{"point": "Geological map described (sketch with title, scale bar, north arrow, legend, grid/ coordinates, quartzite and amphibolite units, strike/ dip and joint symbols, pits, trenches, boreholes, sample lines, cross-section lines)", "marks": 5}, {"point": "Cross-sections across strike showing NE-dipping quartzite with amphibolite sills, overburden, topography, boreholes and quarry limit", "marks": 4}, {"point": "Geotechnical and geochemical results interpreted against specifications (e.g. AIV/ ACV < 30%, LA abrasion < 30-40%, water absorption < 2%; SiO2 for ferro-silicon)", "marks": 5}, {"point": "Reserve by the cross-sectional method: area on each section x distance of influence x specific gravity (2.65 quartzite, 2.85 amphibolite), with a worked example and total", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show.", "Site facts beyond the case text (section areas, dimensions, test values, tonnages) are illustrative assumptions in the model answer."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geo2021-case1', 4, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Bhutan Himalaya is blessed with huge geological potential of construction material resources. The demand for construction materials (stones and aggregates) from our neighbouring countries like India and Bangladesh are significant. Considering its economic potential, the Ministry of Economic Affairs has identified prospective stone quarry sites of quartzite and amphibolite within Daling-Shumar Group in southern Bhutan.
You are assigned as Team Leader to conduct detailed geological assessment of a prospective stone quarry site at Kamji area under Geling Gewog, Chhukha Dzongkhag.
Write a geological report for the detailed assessment works carried out. The report must be written based on detailed geological map, cross-sections, geotechnical and geochemical assay results. Other important components to include are large-scale geological map, cross-sections, table of content, acknowledgement, appendices, figures, field pictures, tables etc.
The following information can be used to write the report.
1. Introduction: background including literature review, desktop planning and purpose of the study; concise description of the study area including locations, accessibility, topography, drainage, climate, flora and fauna. The study area is within the subtropical zone.
2. Geological setting - Regional geology: the study area is within the Daling-Shumar Group. Local geology: Quartzite - closely jointed, some are milky white with a possibility of ferro-silicon grade; thickness 100 to 200 m; strike variable but dominantly NW-SE, average dip 45°, dip direction variable but dominantly NE. Amphibolite - widely jointed, occurs as sills within quartzite bands; thickness 15 to 20 m; strike and dip similar to the quartzite.
3. Detailed geological assessment (methodology and results): topographical survey and geological mapping at a large scale; pitting and trenching (decide their numbers and spacing based on the scope of work and the scale of mapping); diamond drilling (decide whether it is required based on the nature of the deposit; if required, decide the number and spacing of boreholes based on the characteristics of the target rocks, scope of work and scale of mapping; if not required, justify why); sampling of target rocks for different geotechnical tests for their use in various civil engineering works; decide whether geochemical analysis of the samples is required and define its purpose (if not required, justify why); construction of a detailed geological map containing structural data, rock types, location of pits, trenches, boreholes (if any), samples or sampling lines and cross-section lines, with all mandatory map elements (scale bar, legend, title etc.); construction of geological cross-sections; calculation of the geological (proven) reserve by the cross-sectional method, taking the specific gravity of quartzite and amphibolite as 2.65 and 2.85 respectively.
4. Conclusions and recommendations.

Report section 5: Conclusions and Recommendations. (5 marks)', 'Conclusions: the Kamji site contains a thick quartzite unit (100-200 m) with amphibolite sills (15-20 m), both of good geotechnical quality for construction aggregate and stone, with an estimated proven reserve of several million tonnes (about 3.6 Mt in the illustrative calculation); part of the milky white quartzite may be ferro-silicon grade. Recommendations: develop the quarry with benches about 6-10 m high and safe face angles designed against the 45° NE dip and the joint sets; mine high-silica quartzite separately if confirmed; complete further tests (ASR, petrography) and infill drilling if required; obtain environmental and forestry clearance and consult the community; plan drainage, dust and noise control, safe blasting, waste dumping and progressive reclamation; and assess transport routes and markets in India and Bangladesh.', null, '[{"point": "Conclusions: rock types, quality and suitability for construction (and possible ferro-silicon grade), proven reserve, quarry feasibility", "marks": 2.5}, {"point": "Recommendations: quarry design (benches, safe slope angles against NE dip and joints), separate handling of high-silica quartzite, further tests/ drilling, environmental and social clearance, reclamation, dust/ drainage control, market/ transport", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show.", "Site facts beyond the case text (section areas, dimensions, test values, tonnages) are illustrative assumptions in the model answer."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geo2021-case1', 5, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I
Bhutan Himalaya is blessed with huge geological potential of construction material resources. The demand for construction materials (stones and aggregates) from our neighbouring countries like India and Bangladesh are significant. Considering its economic potential, the Ministry of Economic Affairs has identified prospective stone quarry sites of quartzite and amphibolite within Daling-Shumar Group in southern Bhutan.
You are assigned as Team Leader to conduct detailed geological assessment of a prospective stone quarry site at Kamji area under Geling Gewog, Chhukha Dzongkhag.
Write a geological report for the detailed assessment works carried out. The report must be written based on detailed geological map, cross-sections, geotechnical and geochemical assay results. Other important components to include are large-scale geological map, cross-sections, table of content, acknowledgement, appendices, figures, field pictures, tables etc.
The following information can be used to write the report.
1. Introduction: background including literature review, desktop planning and purpose of the study; concise description of the study area including locations, accessibility, topography, drainage, climate, flora and fauna. The study area is within the subtropical zone.
2. Geological setting - Regional geology: the study area is within the Daling-Shumar Group. Local geology: Quartzite - closely jointed, some are milky white with a possibility of ferro-silicon grade; thickness 100 to 200 m; strike variable but dominantly NW-SE, average dip 45°, dip direction variable but dominantly NE. Amphibolite - widely jointed, occurs as sills within quartzite bands; thickness 15 to 20 m; strike and dip similar to the quartzite.
3. Detailed geological assessment (methodology and results): topographical survey and geological mapping at a large scale; pitting and trenching (decide their numbers and spacing based on the scope of work and the scale of mapping); diamond drilling (decide whether it is required based on the nature of the deposit; if required, decide the number and spacing of boreholes based on the characteristics of the target rocks, scope of work and scale of mapping; if not required, justify why); sampling of target rocks for different geotechnical tests for their use in various civil engineering works; decide whether geochemical analysis of the samples is required and define its purpose (if not required, justify why); construction of a detailed geological map containing structural data, rock types, location of pits, trenches, boreholes (if any), samples or sampling lines and cross-section lines, with all mandatory map elements (scale bar, legend, title etc.); construction of geological cross-sections; calculation of the geological (proven) reserve by the cross-sectional method, taking the specific gravity of quartzite and amphibolite as 2.65 and 2.85 respectively.
4. Conclusions and recommendations.

Report section 6: References. (5 marks)', 'A consistent reference list, for example: Gansser, A. (1983) Geology of the Bhutan Himalaya; Long, S. et al. (2011) Geologic map of Bhutan, Journal of Maps; Department of Geology and Mines and Geological Survey of India reports on the Daling-Shumar Group of southern Bhutan; IS 2386 / BS 812 / ASTM standards for testing aggregates; UNFC (2009)/ JORC (2012) codes for reporting reserves; a standard text on surface mining and quarry design. The report also carries a title page, abstract, table of contents, acknowledgement, list of figures and tables, field photographs, the geological map and cross-sections, and appendices with laboratory test results, assay certificates, borehole logs and reserve calculation tables.', null, '[{"point": "References in a consistent style: Gansser 1983; Long et al. 2011 geologic map of Bhutan; DGM/ GSI reports on the Daling-Shumar Group; aggregate test standards (IS 2386/ BS 812/ ASTM); UNFC/ JORC reserve codes; quarry design texts", "marks": 3}, {"point": "Report components: title page, table of contents, acknowledgement, list of figures/ tables, field pictures, appendices (test results, assay certificates, borehole logs, reserve tables)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show.", "Site facts beyond the case text (section areas, dimensions, test values, tonnages) are illustrative assumptions in the model answer."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geo2021-case1', 6, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Landslide Inventory carried out by the Department of Geology and Mines in four southern Dzongkhags of Bhutan show dense spatial distribution of landslides. These landslides pose great threats to lives and properties of people of Bhutan.
Write an essay on landslide covering the topics below.

Definition of Landslide, Landslide Hazard and Risk. (5 marks)', 'A landslide is the movement of a mass of rock, debris or earth down a slope under the influence of gravity (Cruden 1991). Landslide hazard is the probability that a landslide of a given magnitude will occur in a given area within a given period of time. Landslide risk is the expected degree of loss - deaths, injuries, damage to property and disruption of services - due to a landslide; it combines the hazard with the elements at risk (people, houses, roads, farmland) and their vulnerability (degree of damage, 0-1): Risk = Hazard x Vulnerability x Elements at risk.', null, '[{"point": "Landslide: downslope movement of a mass of rock, debris or earth under gravity", "marks": 2}, {"point": "Hazard: probability of a landslide of a given size occurring in a given area within a given period", "marks": 1.5}, {"point": "Risk: expected losses (lives, property, services) = hazard x vulnerability x elements at risk", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geo2021-case2', 1, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Landslide Inventory carried out by the Department of Geology and Mines in four southern Dzongkhags of Bhutan show dense spatial distribution of landslides. These landslides pose great threats to lives and properties of people of Bhutan.
Write an essay on landslide covering the topics below.

Types of landslides. (10 marks)', 'Landslides are classified by type of movement and material - rock, debris or earth (Varnes 1978, updated by Hungr et al. 2014):
1. Falls - free fall of rock or soil from steep cliffs (rockfall on road cuts).
2. Topples - forward rotation of blocks about a point at their base, on steep slopes with joints dipping into the slope.
3. Slides - movement along one or more distinct surfaces: rotational slides (slumps) on curved surfaces in thick soils and weak rocks; translational slides on planar surfaces such as bedding, foliation or joints, including planar and wedge failures in rock.
4. Lateral spreads - extension of a cohesive mass over a weak (often liquefied) layer on gentle slopes.
5. Flows - movement like a viscous fluid: debris flows and mudflows in steep channels during heavy rain, earthflows in clayey soils, and slow creep.
6. Complex landslides - combinations, e.g. a slide that turns into a debris flow.
In southern Bhutan, rockfalls and slides on road cuts, deep-seated slides in weathered phyllite and debris flows in steep streams during the monsoon are common.', null, '[{"point": "Classification by type of movement and material (Varnes 1978/ Hungr et al. 2014)", "marks": 2}, {"point": "Falls and topples", "marks": 2}, {"point": "Slides: rotational and translational (planar, wedge)", "marks": 2}, {"point": "Spreads and flows (debris flow, mudflow, earthflow, creep)", "marks": 2}, {"point": "Complex landslides; examples from Bhutan (rockfalls on highways, debris flows in southern streams)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geo2021-case2', 2, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Landslide Inventory carried out by the Department of Geology and Mines in four southern Dzongkhags of Bhutan show dense spatial distribution of landslides. These landslides pose great threats to lives and properties of people of Bhutan.
Write an essay on landslide covering the topics below.

Causes and Triggers of Landslides (Natural and Human). (10 marks)', 'Causes (preparatory factors) make a slope susceptible over time; a trigger is the event that starts the movement.
Natural causes: steep slopes and high relief of the young Himalaya; weak, weathered, fractured and sheared rocks (phyllite, schist, Siwalik sandstone and mudstone in the south) near major thrusts (MBT, MFT); discontinuities dipping out of the slope; thick colluvium and residual soils; high groundwater and springs; toe erosion by rivers and streams; tectonic uplift.
Natural triggers: intense or prolonged monsoon rainfall (the most common in Bhutan, especially in the southern dzongkhags with very high rainfall), earthquakes, rapid snowmelt, flash floods and GLOFs eroding the slope toe.
Human causes and triggers: road construction and widening (cutting the toe, side-casting spoil), blasting, quarrying and mining, deforestation and shifting cultivation, poorly planned settlements loading slopes, leaking irrigation channels and water pipes, poor road drainage concentrating water, and hydropower tunnels and reservoirs changing groundwater levels.', null, '[{"point": "Distinguish causes (preparatory factors) from triggers", "marks": 1}, {"point": "Natural causes: steep slopes, weak/ weathered/ sheared rocks (phyllite, schist), adverse discontinuities, thick soil/ colluvium, groundwater, toe erosion by rivers, tectonic activity", "marks": 3}, {"point": "Natural triggers: intense or prolonged monsoon rainfall, earthquakes, rapid snowmelt, GLOF/ flash floods", "marks": 2.5}, {"point": "Human causes and triggers: road cutting and slope excavation, blasting, quarrying/ mining, deforestation, poor drainage/ irrigation leakage, loading slopes with buildings or spoil, hydropower works", "marks": 3.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geo2021-case2', 3, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Landslide Inventory carried out by the Department of Geology and Mines in four southern Dzongkhags of Bhutan show dense spatial distribution of landslides. These landslides pose great threats to lives and properties of people of Bhutan.
Write an essay on landslide covering the topics below.

Mitigation or Treatments for different Types of Landslides. (15 marks)', 'Mitigation is chosen according to the landslide type and its causes.
1. Drainage, useful for nearly all types: surface and catch drains above the crown, lined drains on benches, sealing tension cracks, horizontal drains and drainage wells or galleries to lower groundwater.
2. Falls and topples: scaling of loose blocks, rock bolts and dowels, wire mesh or drapery, shotcrete on weak, weathered zones, rockfall catch fences and barriers, catch ditches at the toe and rock sheds over roads.
3. Rotational and translational slides: regrading or flattening the slope and benching, removing load from the head and adding a toe berm or buttress, retaining walls, gabion walls, crib walls, soil nailing, ground anchors, pile walls and shear keys; river training to stop toe erosion.
4. Flows (debris flows, mudflows): check dams and sabo dams in channels, debris retention basins, deflection walls, lined channels and adequate bridge openings, keeping settlements out of flow paths, and rainfall-based early warning.
5. Non-structural and biological measures: bioengineering with grasses, shrubs, bamboo and trees, brush layering and live check dams; landslide hazard zonation and land-use planning to avoid high-hazard zones; relocation of houses at high risk; monitoring and early warning; and community awareness and preparedness.', null, '[{"point": "Drainage (all types): surface drains, catch drains, horizontal drains, wells, sealing cracks", "marks": 3}, {"point": "Falls/ topples: scaling, rock bolts, wire mesh/ drapery, shotcrete, rockfall barriers, catch ditches, rock sheds", "marks": 3}, {"point": "Slides: regrading/ benching, unloading the head, toe buttressing, retaining walls, gabions, soil nails, anchors, piles", "marks": 3}, {"point": "Flows: check dams, debris basins, deflection walls, channel lining, early warning, avoidance", "marks": 3}, {"point": "Non-structural: bioengineering/ vegetation, hazard zonation and land-use planning, relocation, monitoring and early warning, awareness", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geo2021-case2', 4, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II
Landslide Inventory carried out by the Department of Geology and Mines in four southern Dzongkhags of Bhutan show dense spatial distribution of landslides. These landslides pose great threats to lives and properties of people of Bhutan.
Write an essay on landslide covering the topics below.

Investigation and Monitoring of Landslides. (10 marks)', 'Investigation: (1) desk study of topographic and geological maps, satellite imagery, aerial photographs and DEMs, landslide inventory and rainfall records; (2) field engineering geological and geomorphological mapping of the landslide boundary, scarps, cracks, springs and seepage, rock and soil types, and discontinuity surveys; (3) subsurface investigation with boreholes, test pits and trenches, and geophysics (electrical resistivity tomography, seismic refraction) to find the slip surface and groundwater; (4) laboratory tests on soil and rock (grain size, Atterberg limits, shear strength, density, UCS); (5) stability analysis (limit equilibrium or numerical) to find the factor of safety and design remedial works; (6) hazard and risk mapping with GIS.
Monitoring: surface displacement by repeated total-station or GNSS surveys of prisms and pegs, extensometers and crack meters across cracks, drone and satellite (InSAR) imagery; subsurface movement by inclinometers and groundwater by piezometers; rain gauges; with thresholds for automatic early warning systems linked to road closure and evacuation plans.', null, '[{"point": "Desk study and remote sensing (imagery, DEM, inventory), field engineering geological/ geomorphological mapping, discontinuity survey", "marks": 3}, {"point": "Subsurface investigation: drilling, test pits, geophysics (ERT, seismic refraction), laboratory tests, stability analysis", "marks": 3}, {"point": "Monitoring: surface (survey prisms, GNSS, extensometers, crack meters, InSAR/ drone), subsurface (inclinometers, piezometers), rainfall gauges, early warning thresholds", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Geology", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geo2021-case2', 5, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the Mohr-Coulomb shear strength equation τ = c + σn tan φ, the symbol φ stands for', null, 'φ is the angle of internal (shearing) friction; c is cohesion and σn the normal stress on the failure plane.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Angle of internal friction', true, 1), ('B', 'Unit weight', false, 2), ('C', 'Pore water pressure', false, 3), ('D', 'Cohesion', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which measure is most effective in lowering pore water pressure within a landslide mass?', null, 'Horizontal drains drilled into the slope lower the groundwater table and pore pressure, increasing effective stress and shear strength.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Removing vegetation', false, 1), ('B', 'Horizontal (sub-horizontal) drains', true, 2), ('C', 'Shotcreting the slope face', false, 3), ('D', 'Loading the crest of the slope', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which mineral is the principal ore of lead?', null, 'Galena (PbS) is the main lead ore; sphalerite is zinc sulphide, pyrite iron sulphide and magnetite an iron oxide.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Galena', true, 1), ('B', 'Magnetite', false, 2), ('C', 'Pyrite', false, 3), ('D', 'Sphalerite', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under the UNFC/ JORC classification, which mineral resource category has the highest geological confidence?', null, 'Measured resources are the best known (closely spaced sampling); then indicated and inferred.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Indicated', false, 1), ('B', 'Reconnaissance', false, 2), ('C', 'Measured', true, 3), ('D', 'Inferred', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Tungsten is mainly obtained from which minerals?', null, 'Wolframite ((Fe,Mn)WO4) and scheelite (CaWO4) are the tungsten ores.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Wolframite and scheelite', true, 1), ('B', 'Cassiterite and rutile', false, 2), ('C', 'Chromite and ilmenite', false, 3), ('D', 'Bauxite and gibbsite', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Phyllite is a low-grade metamorphic rock formed mainly from', null, 'Shale/ mudstone becomes slate, then phyllite, then schist with increasing metamorphic grade.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Shale or mudstone', true, 1), ('B', 'Limestone', false, 2), ('C', 'Granite', false, 3), ('D', 'Basalt', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In cement manufacture, which mineral is ground with the clinker to control the setting time?', null, 'About 3-5% gypsum is added to clinker to retard the rapid setting of tricalcium aluminate.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Halite', false, 1), ('B', 'Dolomite', false, 2), ('C', 'Gypsum', true, 3), ('D', 'Quartz', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
commit;

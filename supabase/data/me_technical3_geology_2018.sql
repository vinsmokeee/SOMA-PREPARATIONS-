-- ME Paper III (Technical, Geology): BCSE 2018, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'geology', 'Geology' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'geology') is null then raise exception 'unknown specialisation geology'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Asthenosphere is a part of _______________________.', null, 'The asthenosphere is the weak, ductile part of the upper mantle below the lithosphere.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Geology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Upper Mantle', true, 1), ('B', 'Core', false, 2), ('C', 'Lower Mantle', false, 3), ('D', 'Crust', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In geological time scale, Devonian is:', null, 'Devonian (about 419-359 Ma) is older than the Jurassic; it is younger than Silurian and older than Permian.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Geology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Younger than Permian', false, 1), ('B', 'Older than Jurassic', true, 2), ('C', 'Younger than Miocene', false, 3), ('D', 'Older than Silurian', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which class of rock is the most dominant near earth’s surface?', null, 'Sedimentary rocks cover about three quarters of the land surface, a thin layer over igneous and metamorphic rocks.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Geology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Metamorphic rock', false, 1), ('B', 'Sedimentary rock', true, 2), ('C', 'Igneous rock', false, 3), ('D', 'Sedimentary and Metamorphic rocks', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is an evidence of metamorphism?', null, 'Foliation (planar fabric from aligned minerals) is the typical sign of metamorphism.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Geology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'En echelon veins', false, 1), ('B', 'Striations', false, 2), ('C', 'Foliation', true, 3), ('D', 'Joints', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '________________ is a phenomenon, in which, mineral changes occur in rocks due to adjustments to conditions of increased temperature and pressure.', null, 'Prograde metamorphism: mineral changes as temperature and pressure increase.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Geology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Diagenesis', false, 1), ('B', 'Retrograde metamorphism', false, 2), ('C', 'Prograde metamorphism', true, 3), ('D', 'Solidification', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is the ore mineral of copper?', null, 'Bornite (Cu5FeS4) is a copper ore; galena is lead, sphalerite zinc, pyrite iron sulphide.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Geology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Galena', false, 1), ('B', 'Pyrite', false, 2), ('C', 'Sphalerite', false, 3), ('D', 'Bornite', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Folds and Thrust Faults are dominantly formed in ________________________.', null, 'Folds and thrusts form by compression, mainly at convergent plate boundaries.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Geology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Convergent plate boundary', true, 1), ('B', 'Back-arc tectonic setting', false, 2), ('C', 'Divergent plate boundary', false, 3), ('D', 'Transform plate boundary', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which process is responsible for producing phaneritic textured igneous rock?', null, 'Phaneritic (coarse, visible crystals) texture forms by slow cooling of magma at depth.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Geology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Slow and then rapid cooling of magma at near surface', false, 1), ('B', 'Slow cooling of magma at depth', true, 2), ('C', 'Very rapid cooling of lava on surface', false, 3), ('D', 'Quick and then slow cooling of lava at near surface', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following rock comprise of the most calcium-rich plagioclase feldspars?', null, 'Basalt contains calcium-rich plagioclase (labradorite-bytownite); granite and rhyolite have sodic plagioclase.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Geology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Granite', false, 1), ('B', 'Shale', false, 2), ('C', 'Basalt', true, 3), ('D', 'Rhyolite', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which class of rock occupies more than 50 percent of Bhutan?', null, 'Metamorphic rocks (gneiss, schist, phyllite, quartzite, marble of the Higher and Lesser Himalaya) cover most of Bhutan.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key not verified: Bhutan-specific fact - a Bhutanese geologist must confirm it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Geology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Igneous rock', false, 1), ('B', 'Alluvium', false, 2), ('C', 'Metamorphic rock', true, 3), ('D', 'Sedimentary rock', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '______________ is an industrial mineral.', null, 'Dolomite is an industrial mineral (cement, flux, ferro-alloys); coal is a fuel, chalcopyrite and hematite are ores.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Geology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dolomite', true, 1), ('B', 'Hematite', false, 2), ('C', 'Chalcopyrite', false, 3), ('D', 'Coal', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which geological Formation in Bhutan has the highest dolomite resource?', null, 'Huge dolomite deposits of Bhutan occur in the Manas Formation of the Lesser Himalaya (e.g. Pagli, Samtse).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key not verified: Bhutan-specific fact - a Bhutanese geologist must confirm it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Geology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Shumar Formation', false, 1), ('B', 'Manas Formation', true, 2), ('C', 'Surey Formation', false, 3), ('D', 'Paro Formation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The azimuth dip and dip direction of sandstone bed 60/045 is same as:', null, 'Dip 60 towards 045 (NE) means strike is 045 - 90 = 315 = N45 W, so N45W/60 NE.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Geology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'S45°E/60° SW', false, 1), ('B', 'N45°E/60° NW', false, 2), ('C', 'N60°W/45° NE', false, 3), ('D', 'N45°W/60° NE', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Shear bands within schist are typical example of ____________________.', null, 'Shear bands in schist form by ductile flow at depth, not by fracturing.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Geology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ductile deformation', true, 1), ('B', 'Diagenesis', false, 2), ('C', 'Low P & T deformation', false, 3), ('D', 'Brittle deformation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'CaSO4.2H2O is a chemical composition of _________________.', null, 'Gypsum is CaSO4.2H2O; anhydrite is CaSO4 without water.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Geology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Dolomite', false, 1), ('B', 'Talc', false, 2), ('C', 'Gypsum', true, 3), ('D', 'Anhydrite', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following mineral is NOT index metamorphic mineral?', null, 'Calcite is not an index metamorphic mineral; staurolite, kyanite and sillimanite are.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Geology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Kyanite', false, 1), ('B', 'Staurolite', false, 2), ('C', 'Calcite', true, 3), ('D', 'Sillimanite', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following rock or mineral is the main raw material for production of Plaster of Paris (PoP) in Bhutan?', null, 'Plaster of Paris is made by heating gypsum (calcium sulphate dihydrate).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Answer key not verified: Bhutan-specific fact - a Bhutanese geologist must confirm it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Geology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Talc', false, 1), ('B', 'Gypsum', true, 2), ('C', 'Limestone', false, 3), ('D', 'Dolomite', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following mineral is non-silicate mineral?', null, 'Ilmenite (FeTiO3) is an oxide; muscovite, talc and orthoclase are silicates.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Geology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Orthoclase', false, 1), ('B', 'Muscovite', false, 2), ('C', 'Ilmenite', true, 3), ('D', 'Talc', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Point Load Test is a geotechnical test for determining the _______________ of the rock.', null, 'The point load test gives the point load strength index of rock, used to estimate its strength.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Geology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Moisture content', false, 1), ('B', 'Porosity', false, 2), ('C', 'Specific gravity', false, 3), ('D', 'Strength Index', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Brittle deformation of rocks tends to occur in which of the following condition or environment?', null, 'Brittle deformation occurs at shallow depth, low pressure and temperature.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Geology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'High pressure-temperature environment', false, 1), ('B', 'Deeper than 20 km depth of earth', false, 2), ('C', 'Lower mantle', false, 3), ('D', 'Low pressure-temperature environment', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Chekha Formation in Bhutan falls under ___________________.', null, 'The Chekha Formation belongs to the Tethyan Sedimentary Series (Tethyan zone) of Bhutan.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Geology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Tethyn Zone', true, 1), ('B', 'LHS', false, 2), ('C', 'Baxa Group', false, 3), ('D', 'Daling-Shumar Group', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following element is a trace element in a barren leucogranite?', null, 'Si, Al and Na are major elements in granite; tin (Sn) is only a trace element in barren granite.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Geology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Si', false, 1), ('B', 'Sn', true, 2), ('C', 'Al', false, 3), ('D', 'Na', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'At epicenter, which of the following earthquake is most likely to result in highest intensity?', null, 'A shallow-focus earthquake of the same magnitude gives stronger shaking at the epicentre than a deep one.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Geology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '7.0 magnitude with shallow depth source', true, 1), ('B', '7.0 magnitude with deep source', false, 2), ('C', '4.0 magnitude with shallow depth source', false, 3), ('D', '4.0 magnitude with deep source', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Landslides are very common in southern Bhutan. Explain the main causative factors of landslides in this region.', 'Southern Bhutan has some of the highest rainfall in the country and very steep, young terrain, so landslides are common. The main causes are:
Natural factors: (i) Intense and prolonged monsoon rain (several thousand mm a year in the foothills) that saturates soil and weathered rock, raises pore-water pressure and adds weight; (ii) steep slopes carved by fast rivers; (iii) weak, weathered and poorly cemented rocks - Siwalik sandstone, mudstone and shale, and phyllite/ schist of the Lesser Himalaya - and thick soil and colluvium cover; (iv) structure: joints, foliation and bedding that dip out of the slope, and faults and shear zones such as the Main Boundary Thrust and Main Frontal Thrust that crush the rock; (v) earthquakes; and (vi) river and stream undercutting of the toe of the slope.
Human factors: (vii) road cutting and benching that remove slope support and change drainage; (viii) poor drainage and water leakage from irrigation, canals and settlements; (ix) loss of vegetation through deforestation, fire and overgrazing; and (x) construction and dumping on unstable slopes.
Usually it is a combination - heavy rain acting on weak rock and a cut slope - that triggers failure.', null, '[{"point": "Natural: intense monsoon rainfall, steep slopes, weak weathered rocks (Siwalik sandstone, shale, phyllite), thick colluvium/ soil, discontinuities and faults (MBT/ MFT), seismicity, river undercutting", "marks": 3}, {"point": "Human: road construction and slope cutting, poor drainage, deforestation, irrigation/ water seepage, settlements and construction on unstable ground", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Geology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Explain the main types of rock weathering with an example each. Why is weathering important?', 'Types of weathering:
1. Physical (mechanical) weathering breaks rock into smaller pieces without changing its chemistry - for example frost wedging (water freezes in cracks and expands, common at high altitude in Bhutan), exfoliation or thermal expansion in granite, salt crystal growth and root wedging.
2. Chemical weathering changes the minerals - for example hydrolysis of feldspar to clay minerals, oxidation of iron-bearing minerals and pyrite to iron oxides (rust), dissolution of limestone and marble by acidic rainwater (carbonation) that forms caves and karst, and hydration of anhydrite to gypsum.
3. Biological weathering is by living things - for example lichens and plant roots that produce acids or split rock.
Importance: weathering produces soil, which supports agriculture and forests; it supplies sediment that forms sedimentary rocks; it shapes landscapes; it concentrates some ores (laterite, bauxite, residual deposits); it releases nutrients; and it controls slope stability and the durability of buildings and construction materials, since weathered rock is weaker.', null, '[{"point": "Physical (mechanical) weathering with example: frost wedging, thermal expansion/ exfoliation, salt crystal growth, root wedging", "marks": 1.5}, {"point": "Chemical weathering with example: hydrolysis (feldspar to clay), oxidation (pyrite/ iron minerals to rust), solution/ carbonation (limestone), hydration; biological weathering example", "marks": 1.5}, {"point": "Importance: soil formation, sediment supply, landforms, ore enrichment (laterite, bauxite), nutrient release, but also slope failure and damage to structures", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Geology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Draw Bowen''s Reaction Series and explain its relevance in terms of crystallisation of minerals from magma and the formation of different types of igneous rock.', 'Drawing (students sketch on paper): a "Y" shaped diagram. The left branch (discontinuous series) runs down from olivine to pyroxene to amphibole to biotite; the right branch (continuous series) runs down from calcium-rich plagioclase to sodium-rich plagioclase; both branches join into one line leading to potassium feldspar, muscovite and finally quartz at the bottom. Temperature (about 1200 deg C at the top to about 600 deg C at the bottom) is shown falling downwards.
Explanation and relevance: Bowen showed that as a magma cools, minerals crystallise in a fixed order. At high temperature, olivine, pyroxene and Ca-rich plagioclase form first and are rich in iron, magnesium and calcium; as cooling continues, earlier minerals react with the melt and change (discontinuous series) or change composition gradually (continuous series), and the remaining melt becomes richer in silica, sodium, potassium and aluminium, so that K-feldspar, muscovite and quartz crystallise last.
The series explains the types of igneous rock: ultramafic and mafic rocks (peridotite, gabbro, basalt) are made of early minerals; intermediate rocks (diorite, andesite) from the middle of the series; and felsic rocks (granite, rhyolite) from the last minerals. It explains magmatic differentiation and fractional crystallisation (early crystals settle out, leaving a more silica-rich melt), why quartz and olivine are rarely found together, and the common mineral associations in rocks. It also relates to weathering: minerals that crystallise first at high temperature (olivine, Ca-plagioclase) are the least stable at the surface, and quartz the most stable.', null, '[{"point": "Drawing: two branches (discontinuous: olivine, pyroxene, amphibole, biotite; continuous: Ca-plagioclase to Na-plagioclase) merging to K-feldspar, muscovite, quartz; temperature falls downward", "marks": 2}, {"point": "Explanation: order of crystallisation as magma cools; early high-temperature Fe-Mg minerals, later silica-rich minerals; reaction relation", "marks": 1.5}, {"point": "Relevance: ultramafic/ mafic/ intermediate/ felsic rocks (peridotite, gabbro/ basalt, diorite/ andesite, granite/ rhyolite); magmatic differentiation, fractional crystallisation; weathering stability", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Geology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Detailed exploration of the Dongkola marble deposit
The occurrence of marble bands in Thimphu and Paro Dzongkhags is well known. Marble is currently mined at places like Gidaphu and Khariphu under Thimphu Dzongkhag and exported in raw form to Bangladesh and India for industrial uses. The demand for marble has increased significantly in recent years, mainly from Bangladesh for the production of chicken feed. Regional geological mapping on a 1:50000 scale between Gidaphu (Thimphu) and Shaba (Paro) was therefore carried out as part of the 2016-17 plan (11th FYP) of the Department of Geology and Mines, covering about 70 km2.
During this mapping three potential mineable sites (Kariphu Site-1 and 2 in Thimphu; Dongkola Site-3 in Paro) were identified. Site-3 at Dongkola is the most promising in grade (CaO 52.39%, MgO 1.07%) and reserve (10.5 million metric tons), so the Department plans detailed exploration of this site in 2018-19 to prove grade and reserve for auctioning. You are assigned as the principal investigator. Write a report outlining the detailed exploration, with these components: (1) Introduction, (2) Geological setting, (3) Materials and methods, (4) Results and discussion, (5) Conclusions and recommendations, and (6) References, plus table of contents, figures, maps and tables as needed.
Information you can use:
Introduction: background, significance, scope and limits, clear aims and objectives, and a description of the study area (location, access, topography, drainage, climate, flora, fauna). Site 3 is in the temperate zone, about 2 km SE of Dongkola Goenpa, two and a half hours'' walk from Khariphu village.
Geological setting: the regional geology is the Paro Formation, with marble in the Paro Formation. From footwall (bottom) to hanging wall (top): micaceous quartzite with mica-schist; crystalline marble; massive quartzite. The marble is mostly greyish white, medium to coarse grained, hard and compact. In the Dongkola area it trends N80E to E-W with a 20 to 25 degree dip towards NW to N.
Detailed exploration shall involve accurate delineation of the deposit: topographic survey and large-scale geological mapping (choose the scale yourself), pitting and trenching, diamond drilling (choose numbers and spacing), sampling of outcrops and cores with geochemical analysis, geological cross-sections, calculation of proven reserve by the cross-sectional method (specific gravity of marble 2.5) and a sketch geological map with structural data, rock types, pits, trenches, boreholes, sample lines, cross-section lines and all mandatory map elements (legend, title, etc.).

Introduction: Write the introduction of the report - background, significance, scope, aims and objectives, and a description of the study area. (8 marks)', 'Background: marble bands of the Paro Formation are mined at Gidaphu and Khariphu and exported in raw form, mostly to Bangladesh and India, where demand is rising (for example as a calcium source for chicken feed). Regional mapping at 1:50000 (about 70 km2, 2016-17) identified three potential sites; Dongkola Site-3 has the best grade (CaO 52.39%, MgO 1.07%) and an estimated 10.5 million tonnes. Detailed exploration is needed to prove grade and reserve so that the site can be auctioned.
Aim and objectives: to delineate the Dongkola marble deposit accurately; to prove its grade and geological reserve; to assess its suitability for mining; and to recommend a mine plan or further work. Scope and limits: the work covers surface mapping, pits, trenches and drilling within the licence area only, and the reserve is limited by the number of drill holes and accessibility.
Study area: Site-3 lies about 2 km south-east of Dongkola Goenpa in Paro Dzongkhag, a two-and-a-half-hour walk from Khariphu village (no vehicle road yet). It lies in the temperate zone, with steep forested slopes drained by small streams that flow to the Paro Chhu; cool temperate climate with monsoon rain and winter snow; vegetation of blue pine, mixed conifer and broadleaf forest with rhododendron, and wildlife typical of temperate forest, which must be considered for environmental clearance.', null, '[{"point": "Background and significance: marble demand (chicken feed, industry), export in raw form, need to prove grade and reserve for auction, results of 1:50000 regional mapping", "marks": 2}, {"point": "Aims and objectives (delineate deposit, prove grade and reserve, recommend mine plan) and scope/ limits", "marks": 3}, {"point": "Study area: location (about 2 km SE of Dongkola Goenpa, Paro; 2.5 h walk from Khariphu), access, topography, drainage, climate (temperate), flora and fauna", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show.", "The drilling, spacing and reserve figures in the model answer are an illustrative design (the paper leaves them to the candidate); the reserve example is built to agree with the 10.5 Mt given."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Geology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geo2018-case1', 1, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Detailed exploration of the Dongkola marble deposit
The occurrence of marble bands in Thimphu and Paro Dzongkhags is well known. Marble is currently mined at places like Gidaphu and Khariphu under Thimphu Dzongkhag and exported in raw form to Bangladesh and India for industrial uses. The demand for marble has increased significantly in recent years, mainly from Bangladesh for the production of chicken feed. Regional geological mapping on a 1:50000 scale between Gidaphu (Thimphu) and Shaba (Paro) was therefore carried out as part of the 2016-17 plan (11th FYP) of the Department of Geology and Mines, covering about 70 km2.
During this mapping three potential mineable sites (Kariphu Site-1 and 2 in Thimphu; Dongkola Site-3 in Paro) were identified. Site-3 at Dongkola is the most promising in grade (CaO 52.39%, MgO 1.07%) and reserve (10.5 million metric tons), so the Department plans detailed exploration of this site in 2018-19 to prove grade and reserve for auctioning. You are assigned as the principal investigator. Write a report outlining the detailed exploration, with these components: (1) Introduction, (2) Geological setting, (3) Materials and methods, (4) Results and discussion, (5) Conclusions and recommendations, and (6) References, plus table of contents, figures, maps and tables as needed.
Information you can use:
Introduction: background, significance, scope and limits, clear aims and objectives, and a description of the study area (location, access, topography, drainage, climate, flora, fauna). Site 3 is in the temperate zone, about 2 km SE of Dongkola Goenpa, two and a half hours'' walk from Khariphu village.
Geological setting: the regional geology is the Paro Formation, with marble in the Paro Formation. From footwall (bottom) to hanging wall (top): micaceous quartzite with mica-schist; crystalline marble; massive quartzite. The marble is mostly greyish white, medium to coarse grained, hard and compact. In the Dongkola area it trends N80E to E-W with a 20 to 25 degree dip towards NW to N.
Detailed exploration shall involve accurate delineation of the deposit: topographic survey and large-scale geological mapping (choose the scale yourself), pitting and trenching, diamond drilling (choose numbers and spacing), sampling of outcrops and cores with geochemical analysis, geological cross-sections, calculation of proven reserve by the cross-sectional method (specific gravity of marble 2.5) and a sketch geological map with structural data, rock types, pits, trenches, boreholes, sample lines, cross-section lines and all mandatory map elements (legend, title, etc.).

Geological setting: Describe the regional and local geology of the area. (6 marks)', 'Regional geology: the area lies in the Paro Formation, a package of garnet-mica schist, quartzite, marble and calc-silicate rock in western Bhutan that is flanked by Higher (Greater) Himalayan rocks; it is metamorphosed to medium-high grade and its exact tectonic correlation is still debated.
Local geology: the succession from the footwall (bottom) to the hanging wall (top) is micaceous quartzite with mica-schist, then crystalline marble, then massive quartzite. The marble is mostly greyish white, medium to coarse grained, hard and compact, which indicates good quality for industrial use. In the Dongkola area the beds trend N80E to E-W and dip 20 to 25 degrees towards the north-west to north (gentle dip), so the marble band forms a gently dipping layer between quartzites; the outcrop will form a wide belt on the slope and its thickness can be found from cross-sections. Folds, faults and joints should be mapped because they affect reserve continuity and mining.', null, '[{"point": "Regional: Paro Formation (Lesser/ Higher Himalaya setting, metasedimentary succession of quartzite, schist, marble), tectonic position", "marks": 2}, {"point": "Local: footwall to hanging wall - micaceous quartzite with mica-schist; crystalline marble; massive quartzite", "marks": 2}, {"point": "Marble properties and structure: greyish white, medium to coarse, hard and compact; N80E to E-W, 20-25 degree dip NW to N", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show.", "The drilling, spacing and reserve figures in the model answer are an illustrative design (the paper leaves them to the candidate); the reserve example is built to agree with the 10.5 Mt given."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Geology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geo2018-case1', 2, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Detailed exploration of the Dongkola marble deposit
The occurrence of marble bands in Thimphu and Paro Dzongkhags is well known. Marble is currently mined at places like Gidaphu and Khariphu under Thimphu Dzongkhag and exported in raw form to Bangladesh and India for industrial uses. The demand for marble has increased significantly in recent years, mainly from Bangladesh for the production of chicken feed. Regional geological mapping on a 1:50000 scale between Gidaphu (Thimphu) and Shaba (Paro) was therefore carried out as part of the 2016-17 plan (11th FYP) of the Department of Geology and Mines, covering about 70 km2.
During this mapping three potential mineable sites (Kariphu Site-1 and 2 in Thimphu; Dongkola Site-3 in Paro) were identified. Site-3 at Dongkola is the most promising in grade (CaO 52.39%, MgO 1.07%) and reserve (10.5 million metric tons), so the Department plans detailed exploration of this site in 2018-19 to prove grade and reserve for auctioning. You are assigned as the principal investigator. Write a report outlining the detailed exploration, with these components: (1) Introduction, (2) Geological setting, (3) Materials and methods, (4) Results and discussion, (5) Conclusions and recommendations, and (6) References, plus table of contents, figures, maps and tables as needed.
Information you can use:
Introduction: background, significance, scope and limits, clear aims and objectives, and a description of the study area (location, access, topography, drainage, climate, flora, fauna). Site 3 is in the temperate zone, about 2 km SE of Dongkola Goenpa, two and a half hours'' walk from Khariphu village.
Geological setting: the regional geology is the Paro Formation, with marble in the Paro Formation. From footwall (bottom) to hanging wall (top): micaceous quartzite with mica-schist; crystalline marble; massive quartzite. The marble is mostly greyish white, medium to coarse grained, hard and compact. In the Dongkola area it trends N80E to E-W with a 20 to 25 degree dip towards NW to N.
Detailed exploration shall involve accurate delineation of the deposit: topographic survey and large-scale geological mapping (choose the scale yourself), pitting and trenching, diamond drilling (choose numbers and spacing), sampling of outcrops and cores with geochemical analysis, geological cross-sections, calculation of proven reserve by the cross-sectional method (specific gravity of marble 2.5) and a sketch geological map with structural data, rock types, pits, trenches, boreholes, sample lines, cross-section lines and all mandatory map elements (legend, title, etc.).

Materials and methods: Outline the exploration programme you will undertake (mapping, pitting and trenching, drilling, sampling and analysis), with scales, numbers and spacings you decide. (16 marks)', '1. Topographic survey and geological mapping: set out a grid with a total station or DGPS and make a topographic map at 1:1000 to 1:2000; map the deposit at the same large scale (for example 1:2000) over about 1 km2 along traverses 50 m apart across the strike, recording rock type, contacts, strike and dip, folds, faults, joints, weathering and sample points.
2. Pitting and trenching: dig trenches across strike every 50 to 100 m (for example 10 trenches 20-30 m long) and shallow pits where cover is thick, to expose the marble and its contacts; log, photograph and channel-sample them.
3. Diamond drilling: drill about 8 to 10 inclined holes on a grid of about 100 m x 100 m (spacing to be tightened if the continuity is poor), designed to cut the 20-25 degree north-west dipping beds at a high angle and to reach the footwall quartzite; use triple tube or wireline to get at least 90% core recovery, then log, photograph, split and store the core.
4. Sampling and analysis: collect channel samples from trenches and 1 m (or lithology-based) core samples, with duplicates, standards and blanks; analyse CaO, MgO, SiO2, Al2O3, Fe2O3 and loss on ignition (XRF or wet chemistry) at an accredited laboratory, plus whiteness, density (specific gravity 2.5) and thin-section petrography.
5. Cross-sections and modelling: construct geological cross-sections from the map, trenches and boreholes, then estimate the reserve. Health, safety, environmental management and community consultation continue throughout.', null, '[{"point": "Topographic survey (total station/ DGPS) and large-scale geological mapping (e.g. 1:2000 over about 1 km2, traverses 50-100 m apart)", "marks": 4}, {"point": "Pitting and trenching: trenches across strike every 50-100 m, pits on the outcrop; logging and channel sampling", "marks": 4}, {"point": "Diamond drilling: e.g. 8-10 holes on a 100 m grid, inclined to cut the 20-25 degree dipping beds, core recovery above 90%, logs, photos, storage", "marks": 4}, {"point": "Sampling and lab analysis: channel/ core samples (1 m), QA/QC, XRF/ chemical analysis of CaO, MgO, SiO2, LOI; density and petrography", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 16,
    1728, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show.", "The drilling, spacing and reserve figures in the model answer are an illustrative design (the paper leaves them to the candidate); the reserve example is built to agree with the 10.5 Mt given."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Geology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geo2018-case1', 3, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.5, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Detailed exploration of the Dongkola marble deposit
The occurrence of marble bands in Thimphu and Paro Dzongkhags is well known. Marble is currently mined at places like Gidaphu and Khariphu under Thimphu Dzongkhag and exported in raw form to Bangladesh and India for industrial uses. The demand for marble has increased significantly in recent years, mainly from Bangladesh for the production of chicken feed. Regional geological mapping on a 1:50000 scale between Gidaphu (Thimphu) and Shaba (Paro) was therefore carried out as part of the 2016-17 plan (11th FYP) of the Department of Geology and Mines, covering about 70 km2.
During this mapping three potential mineable sites (Kariphu Site-1 and 2 in Thimphu; Dongkola Site-3 in Paro) were identified. Site-3 at Dongkola is the most promising in grade (CaO 52.39%, MgO 1.07%) and reserve (10.5 million metric tons), so the Department plans detailed exploration of this site in 2018-19 to prove grade and reserve for auctioning. You are assigned as the principal investigator. Write a report outlining the detailed exploration, with these components: (1) Introduction, (2) Geological setting, (3) Materials and methods, (4) Results and discussion, (5) Conclusions and recommendations, and (6) References, plus table of contents, figures, maps and tables as needed.
Information you can use:
Introduction: background, significance, scope and limits, clear aims and objectives, and a description of the study area (location, access, topography, drainage, climate, flora, fauna). Site 3 is in the temperate zone, about 2 km SE of Dongkola Goenpa, two and a half hours'' walk from Khariphu village.
Geological setting: the regional geology is the Paro Formation, with marble in the Paro Formation. From footwall (bottom) to hanging wall (top): micaceous quartzite with mica-schist; crystalline marble; massive quartzite. The marble is mostly greyish white, medium to coarse grained, hard and compact. In the Dongkola area it trends N80E to E-W with a 20 to 25 degree dip towards NW to N.
Detailed exploration shall involve accurate delineation of the deposit: topographic survey and large-scale geological mapping (choose the scale yourself), pitting and trenching, diamond drilling (choose numbers and spacing), sampling of outcrops and cores with geochemical analysis, geological cross-sections, calculation of proven reserve by the cross-sectional method (specific gravity of marble 2.5) and a sketch geological map with structural data, rock types, pits, trenches, boreholes, sample lines, cross-section lines and all mandatory map elements (legend, title, etc.).

Results and discussion: Explain how you will calculate the proven reserve by the cross-sectional method (specific gravity 2.5) and what the geological map and sections should show. (12 marks)', 'Reserve calculation (cross-sectional method): draw cross-sections across strike through the boreholes and trenches; measure the area of marble (A) on each section; the volume between two adjacent sections a distance d apart is V = d x (A1 + A2) / 2, and the end blocks are taken as wedges, V = d x A / 2 (or a cone); then tonnage = volume x specific gravity (2.5). Use only proven (drill-intersected) blocks for the proven reserve and apply a mining loss factor if required.
Illustration (to show the working; not measured data): with 8 sections 100 m apart there are 7 blocks; if the mean section area is 6000 m2, volume = 7 x 100 x 6000 = 4.2 million m3, and tonnage = 4.2 million x 2.5 = 10.5 million tonnes, which is the reserve estimated by the regional mapping. Real values must come from the measured sections.
Geological map and sections: the sketch map should show the three rock units (micaceous quartzite and mica-schist, marble, massive quartzite), the strike and dip symbols (N80E to E-W, 20-25 degrees NW to N), faults and folds, the locations of pits, trenches, boreholes and sample lines, and the section lines; it must include title, legend, scale bar, north arrow, grid coordinates, author and date. The cross-sections should show the marble band between the quartzites, the borehole traces and the topography.
Discussion: with CaO of about 52% and MgO about 1%, the marble is a high-purity calcium marble suitable for chicken feed and animal-feed grade calcium carbonate, lime, filler and chemical use; variation of grade across the deposit, silica from quartzite, waste thickness and slope stability should be discussed.', null, '[{"point": "Method: area of marble on each section; volume between sections = mean of two areas x distance (end sections by cone/ wedge rule); tonnage = volume x SG 2.5", "marks": 4}, {"point": "Worked illustration: 8 sections 100 m apart, mean area 6000 m2 gives 4.2 million m3 x 2.5 = 10.5 Mt (agrees with the given reserve)", "marks": 4}, {"point": "Geological map and sections: structure, rock types, pits, trenches, boreholes, sample lines and section lines; legend, title, scale, north arrow, coordinates, reference; grade discussion (CaO above 52%, MgO low, suitable for chicken feed, lime, filler)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show.", "The drilling, spacing and reserve figures in the model answer are an illustrative design (the paper leaves them to the candidate); the reserve example is built to agree with the 10.5 Mt given."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Geology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geo2018-case1', 4, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: Detailed exploration of the Dongkola marble deposit
The occurrence of marble bands in Thimphu and Paro Dzongkhags is well known. Marble is currently mined at places like Gidaphu and Khariphu under Thimphu Dzongkhag and exported in raw form to Bangladesh and India for industrial uses. The demand for marble has increased significantly in recent years, mainly from Bangladesh for the production of chicken feed. Regional geological mapping on a 1:50000 scale between Gidaphu (Thimphu) and Shaba (Paro) was therefore carried out as part of the 2016-17 plan (11th FYP) of the Department of Geology and Mines, covering about 70 km2.
During this mapping three potential mineable sites (Kariphu Site-1 and 2 in Thimphu; Dongkola Site-3 in Paro) were identified. Site-3 at Dongkola is the most promising in grade (CaO 52.39%, MgO 1.07%) and reserve (10.5 million metric tons), so the Department plans detailed exploration of this site in 2018-19 to prove grade and reserve for auctioning. You are assigned as the principal investigator. Write a report outlining the detailed exploration, with these components: (1) Introduction, (2) Geological setting, (3) Materials and methods, (4) Results and discussion, (5) Conclusions and recommendations, and (6) References, plus table of contents, figures, maps and tables as needed.
Information you can use:
Introduction: background, significance, scope and limits, clear aims and objectives, and a description of the study area (location, access, topography, drainage, climate, flora, fauna). Site 3 is in the temperate zone, about 2 km SE of Dongkola Goenpa, two and a half hours'' walk from Khariphu village.
Geological setting: the regional geology is the Paro Formation, with marble in the Paro Formation. From footwall (bottom) to hanging wall (top): micaceous quartzite with mica-schist; crystalline marble; massive quartzite. The marble is mostly greyish white, medium to coarse grained, hard and compact. In the Dongkola area it trends N80E to E-W with a 20 to 25 degree dip towards NW to N.
Detailed exploration shall involve accurate delineation of the deposit: topographic survey and large-scale geological mapping (choose the scale yourself), pitting and trenching, diamond drilling (choose numbers and spacing), sampling of outcrops and cores with geochemical analysis, geological cross-sections, calculation of proven reserve by the cross-sectional method (specific gravity of marble 2.5) and a sketch geological map with structural data, rock types, pits, trenches, boreholes, sample lines, cross-section lines and all mandatory map elements (legend, title, etc.).

Conclusions and recommendations: State the conclusions, recommendations (including the mining plan, environment and auction) and the references you will cite. (8 marks)', 'Conclusions: the Dongkola Site-3 marble is a continuous, gently dipping band of high-purity crystalline marble between micaceous quartzite and massive quartzite; detailed exploration has delineated its extent and thickness and proved the grade (CaO about 52%, MgO about 1%) and a reserve of about 10.5 million tonnes (specific gravity 2.5), subject to the measured data.
Recommendations: report the reserve in a recognised code (JORC or the national guideline) and submit it to the Department of Geology and Mines for approval; auction the site; plan bench mining with safe slopes and waste dumping away from streams; build an access road with proper drainage; carry out environmental clearance (EIA) and community consultation, since the site is in a temperate forest and watershed; drill deeper and further along strike to extend the reserve; and monitor grade control during mining.
References: Department of Geology and Mines regional mapping report (2016-17); Gansser (1983) Geology of the Bhutan Himalaya; published papers on the Paro Formation (for example Long et al. 2011); the laboratory assay certificates; and the national mineral reporting guidelines.', null, '[{"point": "Conclusions: deposit extent, thickness, grade, proven reserve", "marks": 2}, {"point": "Recommendations: auction after approval, mine plan (bench mining), road access, environmental clearance/ EIA, community and safety, further drilling for deeper parts", "marks": 3}, {"point": "References: DGM regional mapping report, Gansser (1983), Long et al. papers on Paro Formation, laboratory reports, JORC/ national code guidelines", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show.", "The drilling, spacing and reserve figures in the model answer are an illustrative design (the paper leaves them to the candidate); the reserve example is built to agree with the 10.5 Mt given."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "source": {"title": "BCSE 2018 Main Examination, Technical Paper III, Geology", "year": 2018, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geo2018-case1', 5, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2018 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'On a geological map, the outcrop of a vertical bed appears as:', null, 'A vertical bed has no horizontal spread, so its trace is a straight line along the strike, whatever the relief.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A line that always follows the contour lines', false, 1), ('B', 'A closed circle', false, 2), ('C', 'A V pointing in the dip direction', false, 3), ('D', 'A straight line along the strike that does not bend with the topography', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'On a geological map, a thick line with small triangles (teeth) along one side usually represents a:', null, 'The sawtooth symbol marks a thrust; the teeth point to the side of the overriding block.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bedding strike line', false, 1), ('B', 'Normal fault', false, 2), ('C', 'Syncline axis', false, 3), ('D', 'Thrust fault, teeth on the upper (hanging wall) side', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which instrument records the ground motion of an earthquake?', null, 'A seismograph records ground shaking; a clinometer measures dip.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Hygrometer', false, 1), ('B', 'Seismograph', true, 2), ('C', 'Clinometer', false, 3), ('D', 'Barometer', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'On a map of scale 1:50,000, 1 cm on the map represents what distance on the ground?', null, '1 cm x 50,000 = 50,000 cm = 500 m.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '5 km', false, 1), ('B', '50 km', false, 2), ('C', '50 m', false, 3), ('D', '500 m', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A "window" (fenster) in a thrust sheet is an area where:', null, 'A tectonic window forms where erosion removes the upper thrust sheet, exposing the footwall rocks beneath.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2018, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Erosion has cut through the thrust sheet and exposed the rocks below it', true, 1), ('B', 'The thrust sheet is thickest', false, 2), ('C', 'A volcano has erupted', false, 3), ('D', 'The rocks are the youngest of the thrust sheet', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
commit;

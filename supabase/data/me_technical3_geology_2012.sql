-- ME Paper III (Technical, Geology): BCSE 2012, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'geology', 'Geology' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'geology') is null then raise exception 'unknown specialisation geology'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Polymorphism in minerals means:', null, 'Polymorphs have the same chemical composition but different crystal structures, e.g. diamond and graphite, or kyanite, andalusite and sillimanite (Al2SiO5).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'biotite, muscovite, and phlogopite', false, 1), ('B', 'same chemical formula but different crystal structures', true, 2), ('C', 'none of the above', false, 3), ('D', 'same crystal structure but different chemical formulas', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Fossiliferous limestone is a:', null, 'Limestone is a sedimentary rock; fossiliferous limestone is made largely of shells and other fossil remains.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'metamorphic rock', false, 1), ('B', 'igneous rock', false, 2), ('C', 'sedimentary rock', true, 3), ('D', 'none of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Ophiolites are pieces of:', null, 'Ophiolites are slices of oceanic crust and upper mantle (peridotite, gabbro, sheeted dykes, pillow basalt, deep-sea sediment) thrust onto a continent.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'continental crust', false, 1), ('B', 'island arc', false, 2), ('C', 'oceanic crust', true, 3), ('D', 'none of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The average thickness of an oceanic crust is:', null, 'Oceanic crust is thin, about 5-10 km (average about 7 km); continental crust averages 30-40 km. 10 km is the closest option.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10 km', true, 1), ('B', '30 km', false, 2), ('C', '40 km', false, 3), ('D', '20 km', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Gneiss is a textural term that indicates:', null, 'Gneiss (gneissic banding) forms in high-grade metamorphism, when temperatures are high enough for light felsic and dark mafic minerals to segregate into bands.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'low temperature metamorphism', false, 1), ('B', 'relics of sedimentary features', false, 2), ('C', 'nothing to do with metamorphism', false, 3), ('D', 'rocks experienced temperature high enough to segregate felsic and mafic minerals', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Protolith of paragneiss is:', null, 'A paragneiss is a gneiss formed from a sedimentary protolith (an orthogneiss comes from an igneous rock).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'none of the above', false, 1), ('B', 'sedimentary rock', true, 2), ('C', 'metamorphic rock', false, 3), ('D', 'igneous rock', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Foliation and lineation are examples of:', null, 'Foliation (planar) and lineation (linear) are rock fabrics - the preferred orientation of grains and structures in a rock.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'rock fabrics', true, 1), ('B', 'metamorphic reaction texture', false, 2), ('C', 'sedimentary structure', false, 3), ('D', 'igneous texture', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'According to the law of original horizontality:', null, 'Steno''s law of original horizontality: sediments are deposited in horizontal or nearly horizontal layers; tilted beds were deformed later.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'sedimentary rocks do not form horizontal or near horizontal layers', false, 1), ('B', 'sedimentary rocks form horizontal or near horizontal layers', true, 2), ('C', 'sedimentary rocks are bent', false, 3), ('D', 'sedimentary rocks are inclined', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Composition zoning in minerals tells us:', null, 'Compositional zoning (e.g. in plagioclase or garnet) records changing conditions during growth - several stages of mineral growth.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'multiple stages of mineral growth', true, 1), ('B', 'minerals are homogeneous', false, 2), ('C', 'one stage of mineral growth', false, 3), ('D', 'none of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A good example of oceanic-continental collision is:', null, 'The Andes formed where the oceanic Nazca Plate subducts under continental South America; the Himalayas are continent-continent and the Mariana Trench ocean-ocean.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the Andes', true, 1), ('B', 'the Himalayas', false, 2), ('C', 'Appalachian mountains', false, 3), ('D', 'Mariana trench', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The statement "The summit of Mt. Everest is marine limestone" tells us that:', null, 'Marine limestone with marine fossils at the summit shows that the rocks were deposited in a sea (Tethys) and later uplifted.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'none of the above', false, 1), ('B', 'Mt. Everest was always at its elevation', false, 2), ('C', 'Mt. Everest was once under the sea', true, 3), ('D', 'Mt. Everest was never under the sea', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Joints and faults are distinguished by:', null, 'A fault is a fracture along which the rocks have been displaced (offset); a joint is a fracture with no appreciable offset.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'folds', false, 1), ('B', 'none of the above', false, 2), ('C', 'veins', false, 3), ('D', 'offset', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a strike-slip fault, the hanging wall:', null, 'In a strike-slip fault movement is horizontal, parallel to the strike, so one block moves sideways relative to the other.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'moves horizontally relative to the foot wall', true, 1), ('B', 'moves downwards relative to the foot wall', false, 2), ('C', 'does not move relative to the foot wall', false, 3), ('D', 'none of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The correct order of ages (oldest-youngest) in geologic time scale is:', null, 'Palaeozoic periods from oldest: Cambrian, Ordovician, Silurian, Devonian, Carboniferous, Permian.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cambrian, Ordovician, Silurian, Devonian', true, 1), ('B', 'Permian, Carboniferous, Devonian, Silurian', false, 2), ('C', 'Silurian, Devonian, Ordovician, Cambrian', false, 3), ('D', 'Devonian, Silurian, Ordovician, Cambrian', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'CaMg(CO3)2 is a chemical formula for the mineral:', null, 'CaMg(CO3)2 is dolomite; gypsum is CaSO4.2H2O, talc Mg3Si4O10(OH)2, and limestone is a rock, not a mineral.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'limestone', false, 1), ('B', 'dolomite', true, 2), ('C', 'talc', false, 3), ('D', 'gypsum', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Key factors determining metamorphism are:', null, 'Metamorphism is controlled by pressure, temperature and the composition of the parent rock (with fluids and time); option c is the most complete.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'grain size and crystal structure', false, 1), ('B', 'pressure and temperature', false, 2), ('C', 'pressure, temperature, and composition', true, 3), ('D', 'none of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The term foliation is applied to a:', null, 'Foliation - parallel alignment of platy minerals or banding (slaty cleavage, schistosity, gneissic banding) - is the typical fabric of metamorphic rocks.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'igneous rock', false, 1), ('B', 'metamorphic rock', true, 2), ('C', 'none of the above', false, 3), ('D', 'sedimentary rock', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The softest mineral is:', null, 'Talc is 1 on the Mohs scale; gypsum is 2, calcite 3 and apatite 5.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'gypsum', false, 1), ('B', 'calcite', false, 2), ('C', 'apatite', false, 3), ('D', 'talc', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '360° azimuth is same as ..............:', null, 'An azimuth of 360 degrees is the same direction as 000 degrees - true north.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '180°', false, 1), ('B', '090°', false, 2), ('C', '270°', false, 3), ('D', '000°', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In sillimanite zone, mineral assemblages include:', null, 'The sillimanite zone, the highest-grade Barrovian zone in pelites, is marked by sillimanite with quartz, micas, garnet and plagioclase.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'quartz, muscovite, biotite, garnet, kyanite, plagioclase', false, 1), ('B', 'quartz, muscovite, biotite, garnet, plagioclase', false, 2), ('C', 'quartz, muscovite, biotite, garnet, sillimanite, plagioclase', true, 3), ('D', 'quartz, muscovite, biotite, garnet, staurolite, plagioclase', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Earth''s radius is approximately:', null, 'The Earth''s equatorial radius is about 6,378 km (mean radius 6,371 km).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '6378 miles', false, 1), ('B', '6500 miles', false, 2), ('C', '6500 km', false, 3), ('D', '6,378 km', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The concept that rocks at the bottom of a sedimentary sequence are the oldest is the basis for:', null, 'The law of superposition: in an undisturbed sedimentary sequence the oldest beds are at the bottom and the youngest at the top.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the principle of original horizontality', false, 1), ('B', 'the principle of superposition', true, 2), ('C', 'Newton''s law of gravity', false, 3), ('D', 'the principle of inclusions', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The principle of cross-cutting relationships states that, if rock A cuts across the boundaries of rock B, then:', null, 'A rock or fault that cuts across another must be younger than the rock it cuts, so B is older than A.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A is older than B', false, 1), ('B', 'A and B are of the same age', false, 2), ('C', 'no conclusions about the relative age can be made', false, 3), ('D', 'B is older than A', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The principle of inclusions states that, if a fragment of rock A is included in another rock B, then:', null, 'Fragments (inclusions) must exist before they are enclosed, so the included rock A is older than the host rock B.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A and B are of the same age', false, 1), ('B', 'no conclusions about the relative age can be made', false, 2), ('C', 'A is older than B', true, 3), ('D', 'B is older than A', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a Barrovian sequence, a shale parent rock undergoing full sequence of metamorphism is:', null, 'With increasing metamorphic grade, shale becomes slate, then phyllite, then schist, then gneiss.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'slate, phyllite, schist, and gneiss', true, 1), ('B', 'phyllite, slate, schist, gneiss', false, 2), ('C', 'schist, phyllite, slate, gneiss', false, 3), ('D', 'gneiss, slate, phyllite, schist', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Mg-endmember garnet is:', null, 'Pyrope is the Mg end-member, Mg3Al2(SiO4)3; almandine is Fe, spessartine Mn and grossular Ca.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Grossular', false, 1), ('B', 'Spessartine', false, 2), ('C', 'Pyrope', true, 3), ('D', 'Almandine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Undulose extinction and serrate grain boundaries of quartz crystals indicate:', null, 'Undulose extinction (bent, strained lattice) and serrated (sutured) grain boundaries show crystal-plastic deformation of quartz with dynamic recrystallisation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'recovery of quartz crystals', false, 1), ('B', 'plastic deformation', true, 2), ('C', 'none of the above', false, 3), ('D', 'brittle deformation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'How would you map shear zone in the field?', 'A shear zone is a tabular zone of concentrated deformation. To map it in the field:
1. Recognise it: look for a belt of strongly deformed rock - mylonite or phyllonite with grain-size reduction, an intense foliation and a strong stretching lineation (ductile shear zone), or gouge, breccia and cataclasite in a brittle fault zone. Wall rocks outside show much lower strain, so the zone is marked by a strain gradient (e.g. pebbles or feldspars become progressively flattened and stretched).
2. Locate and trace it: walk traverses across and along the zone, mark its boundaries and width on a topographic base map (with GPS points), and follow it along strike; use aerial photos or satellite images to trace its trend between outcrops.
3. Measure its geometry: record the strike and dip of the mylonitic foliation and of the zone boundaries, and the trend and plunge of the stretching lineation, which shows the direction of movement.
4. Find the sense of shear: on outcrop faces cut parallel to the lineation and perpendicular to the foliation, use kinematic indicators - S-C and C'' (shear band) fabrics, sigma and delta porphyroclasts, mica fish, asymmetric folds, rotated veins and the drag or offset of marker layers - to decide whether the movement was dextral/ sinistral, thrust or normal.
5. Sample and analyse: collect oriented samples for thin sections (microstructures and deformation temperature), plot the data on stereonets, draw cross-sections, and note any mineralisation, veining or alteration along the zone.', null, '[{"point": "Recognise the zone: high-strain belt with mylonite/ phyllonite, strong foliation and stretching lineation, grain-size reduction, possibly cataclasite or breccia (brittle) in its upper part", "marks": 1}, {"point": "Trace and mark its boundaries on a base/ topographic map with GPS; measure the strain gradient from wall rock into the zone; note width and continuity along strike", "marks": 1}, {"point": "Measure the orientation of the shear-zone foliation (strike/dip) and the stretching (mineral) lineation, which gives the slip direction", "marks": 1}, {"point": "Determine the sense of shear from kinematic indicators on the surface parallel to lineation and perpendicular to foliation: S-C fabrics, sigma/ delta porphyroclasts, mica fish, shear bands, asymmetric folds, drag of markers, offset markers", "marks": 1}, {"point": "Collect oriented samples for thin sections (microstructures, deformation temperature), plot data on stereonets, draw cross-sections and record associated mineralisation/ alteration", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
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
  values ('ME', 'short_answer', 'Differentiate pure shear from simple shear.', 'Pure shear and simple shear are the two end-member types of homogeneous plane strain (both with no change in volume):
Pure shear is coaxial deformation: a body is shortened in one direction and extended at right angles to it, like squeezing a square into a rectangle. The principal axes of strain stay parallel to the same material lines throughout - they do not rotate - so the resulting fabrics (foliation, boudinage) are symmetrical.
Simple shear is non-coaxial deformation: layers slide past each other parallel to one plane (the shear plane), like pushing a deck of cards, so a square becomes a parallelogram. The principal strain axes and the material lines rotate as strain increases, which produces asymmetric structures such as S-C fabrics, sigma and delta porphyroclasts, mica fish and rotated folds, used to read the sense of shear.
Natural shear zones commonly show simple shear (often combined with some pure shear, i.e. general shear).', null, '[{"point": "Pure shear: coaxial strain - principal strain axes do not rotate (stay parallel to the same material lines); flattening in one direction, stretching at right angles, with no volume change", "marks": 2}, {"point": "Simple shear: non-coaxial strain - like shearing a deck of cards; displacement parallel to one plane, principal strain axes (and material lines) rotate with progressive strain", "marks": 2}, {"point": "Examples/ products: pure shear gives symmetric fabrics (e.g. symmetric boudins, flattening); simple shear gives asymmetric fabrics (S-C, sigma clasts) typical of shear zones; a sketch of a square becoming a rectangle vs a parallelogram", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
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
  values ('ME', 'short_answer', 'How are stress, strain, and deformation related?', 'Stress is the force acting per unit area on a surface in a rock (measured in pascals, usually MPa). It has normal and shear components and is described by three principal stresses (sigma1 > sigma2 > sigma3); it can be compressional, tensional or shear.
Strain is the change in shape and/or size (length, angles, volume) of the rock caused by the stress; it is dimensionless (e.g. extension = change in length / original length).
Deformation is the whole change a rock body undergoes - translation and rotation of the body plus distortion (strain) and volume change - and it is seen in structures such as folds, faults, joints, cleavage and foliation.
They are related as cause and effect: stress causes strain, and the strain accumulated over time makes the deformation we see. How a rock deforms under a given stress depends on its rheology: at first it deforms elastically (recoverable, stress proportional to strain - Hooke''s law); beyond the elastic limit it either fails by fracturing (brittle - joints, faults, at low temperature and pressure and high strain rate) or flows permanently (ductile/ plastic - folds, foliation, at high temperature and confining pressure, slow strain rate and with fluids). A stress-strain curve shows this: elastic region, yield point, plastic region and rupture.', null, '[{"point": "Stress: force per unit area acting on a rock (normal and shear components; principal stresses sigma1 > sigma2 > sigma3); units Pa/ MPa", "marks": 1}, {"point": "Strain: the change in shape and/or size of the rock (change in length, angle, volume) as a result of stress; dimensionless", "marks": 1}, {"point": "Deformation: the overall change of the rock - translation, rotation, distortion (strain) and dilation - and the structures produced (folds, faults, foliation)", "marks": 1}, {"point": "Relationship: stress is the cause, strain/ deformation the response; how a rock responds depends on its rheology - elastic, ductile (plastic) or brittle - controlled by temperature, confining pressure, strain rate, fluids and rock type; stress-strain curve (elastic limit, yield, rupture)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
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
  values ('ME', 'short_answer', 'Besides pressure and temperature conditions, what are the other important factors that control metamorphism in rocks?', 'Apart from temperature and (confining) pressure, metamorphism is controlled by:
1. Composition of the parent rock (protolith): the bulk chemistry decides which new minerals can grow - a shale becomes slate, phyllite, mica schist with garnet, staurolite, kyanite or sillimanite; a limestone becomes marble; a basalt becomes greenschist or amphibolite; a pure quartz sandstone becomes quartzite.
2. Chemically active fluids: water and carbon dioxide in pores and along grain boundaries act as catalysts, speed up reactions and recrystallisation, and carry dissolved ions in and out of the rock, which can change its composition (metasomatism, e.g. skarns).
3. Differential stress (directed pressure) and deformation: unequal stress during metamorphism aligns platy and elongate minerals, producing foliation and lineation (slaty cleavage, schistosity, gneissic banding), and deformation helps recrystallisation.
4. Time: metamorphic reactions are slow; a long duration of heating lets reactions go to completion and grains grow larger, while short events (e.g. contact metamorphism) may leave reactions incomplete.
(Grain size and permeability of the rock also affect how readily it reacts.)', null, '[{"point": "Composition of the parent rock (protolith) - decides which minerals can form (e.g. shale gives micas, garnet, aluminosilicates; limestone gives marble, calc-silicates)", "marks": 1.5}, {"point": "Chemically active fluids (H2O, CO2) - speed up reactions and transport ions; metasomatism; hydration/ dehydration reactions", "marks": 1.5}, {"point": "Differential stress/ deformation - produces foliation and lineation (slaty cleavage, schistosity) and enhances recrystallisation", "marks": 1}, {"point": "Time (duration and rate of heating) - longer time allows reactions to complete and grains to grow coarser; also grain size/ permeability of the rock", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'geology'), null)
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
  values ('ME', 'passage', 'CASE 1
The Geological Survey of India (GSI) reports high enrichment of rare earth elements (REEs) in south-central Bhutan hosted within iron-stone band of the Siwalik Group. The REE content inside the iron-stone band is anomalously high (ca. 2600-10,000 ppm) compared to its average crustal abundance (ca. 6-8 ppm). To cross-check this unique enrichment of REEs within the synorogenic sediments and evaluate economic viability, the Department of Geology and Mines intends to undertake reconnaissance mapping first and then detailed exploration involving various stages. You are assigned as a principal investigator of this exploration project, outline and describe various stages (I, II, III, and even development phase) of exploration.
Your report should follow the outline below:
1. Introduction - what is the purpose of this project? why your department wants to undertake this project? where is the mineralized zone/area?
2. Geologic Setting (based on previous work) - Regional Geology: the Main Boundary thrust (MBT) that emplaces the Baxa Group atop the Siwalik Group; Baxa Group; Siwalik Group: synorogenic sediments. Local Geology: dominated by Siwalik Group; contains iron-stone bands (remember this is not banded iron formation); iron-stone bands host REEs.
3. Stage I: Reconnaissance study - preliminary mapping; grab iron-stone sample (at least three representative samples from bottom, middle, and top of the section).
Now whether to continue with next stages will depend on several things such as grade, thickness, strike extension of mineralized bands, proximity to the existing infrastructure, and so on.
4. Stage II: Detailed Mapping - stratigraphic section (bottom section, middle section, top section); surveying, geologic cross-section, tracing of iron-stone band; widely spaced boreholes (drilling); geochemical analyses (sampling).
5. Stage III - closely spaced boreholes; improved geologic cross section based on bore hole data; calculation of reserve (proven).
6. Stage IV: Developmental Phase

Report section 1: Introduction - the purpose of the project, why the department wants to undertake it, and where the mineralised zone is. (6 marks)', 'Purpose: The project will verify the high rare earth element (REE) values reported by the Geological Survey of India in iron-stone bands of the Siwalik Group, and then, step by step, establish the extent, grade and tonnage of the mineralised bands to decide whether the deposit could be mined economically.
Why the department wants it: REEs (the lanthanides plus Y and Sc) are critical and strategic raw materials for permanent magnets, electronics, batteries, catalysts, wind turbines and electric vehicles; supply is concentrated in a few countries and demand and prices are high. The reported 2600-10,000 ppm total REE is about 300 to over 1,000 times the average crustal abundance quoted (6-8 ppm for a single element), so the find could be significant. A viable deposit would add a high-value mineral to Bhutan''s resource base and diversify revenue, and the Department of Geology and Mines is mandated to assess national mineral resources. Because the host (synorogenic Siwalik sediments) is unusual for REEs, the anomaly must be confirmed before any investment.
Where: the mineralised zone lies in the Siwalik Group of the southern foothills of south-central Bhutan, in the frontal belt just south of the Main Boundary Thrust. The report gives the dzongkhag, the toposheet and coordinates of the area (from the GSI report), and access by road from the nearest town.', null, '[{"point": "Purpose: verify (cross-check) the GSI-reported REE enrichment in the Siwalik iron-stone bands and evaluate grade, tonnage and economic viability through staged exploration", "marks": 2}, {"point": "Why: REEs are critical/ strategic metals (magnets, electronics, batteries, wind turbines, EVs) with high value and growing demand; 2600-10,000 ppm is several hundred to over a thousand times crustal abundance; possible new mineral revenue and diversification of Bhutan''s economy; DGM''s mandate to assess national mineral resources", "marks": 2}, {"point": "Where: Siwalik foothills of south-central Bhutan, in iron-stone bands of the Siwalik Group just south of the MBT; location by dzongkhag, coordinates/ toposheet and access (from the GSI report)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific geology written from general and web knowledge - a geologist must confirm it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geology2012-case1', 1, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
The Geological Survey of India (GSI) reports high enrichment of rare earth elements (REEs) in south-central Bhutan hosted within iron-stone band of the Siwalik Group. The REE content inside the iron-stone band is anomalously high (ca. 2600-10,000 ppm) compared to its average crustal abundance (ca. 6-8 ppm). To cross-check this unique enrichment of REEs within the synorogenic sediments and evaluate economic viability, the Department of Geology and Mines intends to undertake reconnaissance mapping first and then detailed exploration involving various stages. You are assigned as a principal investigator of this exploration project, outline and describe various stages (I, II, III, and even development phase) of exploration.
Your report should follow the outline below:
1. Introduction - what is the purpose of this project? why your department wants to undertake this project? where is the mineralized zone/area?
2. Geologic Setting (based on previous work) - Regional Geology: the Main Boundary thrust (MBT) that emplaces the Baxa Group atop the Siwalik Group; Baxa Group; Siwalik Group: synorogenic sediments. Local Geology: dominated by Siwalik Group; contains iron-stone bands (remember this is not banded iron formation); iron-stone bands host REEs.
3. Stage I: Reconnaissance study - preliminary mapping; grab iron-stone sample (at least three representative samples from bottom, middle, and top of the section).
Now whether to continue with next stages will depend on several things such as grade, thickness, strike extension of mineralized bands, proximity to the existing infrastructure, and so on.
4. Stage II: Detailed Mapping - stratigraphic section (bottom section, middle section, top section); surveying, geologic cross-section, tracing of iron-stone band; widely spaced boreholes (drilling); geochemical analyses (sampling).
5. Stage III - closely spaced boreholes; improved geologic cross section based on bore hole data; calculation of reserve (proven).
6. Stage IV: Developmental Phase

Report section 2: Geologic setting based on previous work - regional geology (the MBT, the Baxa Group and the Siwalik Group) and local geology (iron-stone bands that host the REEs). (10 marks)', 'Regional geology: from south to north Bhutan is divided into the Sub-Himalaya (Siwalik Group), the Lesser Himalayan Sequence, the Greater Himalayan Sequence and the Tethyan Himalaya, separated by the Main Frontal Thrust (MFT), the Main Boundary Thrust (MBT), the Main Central Thrust and the South Tibetan Detachment. Previous work: GSI mapping, Gansser (1983), Bhargava (1995) and later structural studies (e.g. McQuarrie and others, Long and others).
The MBT is a major north-dipping thrust fault along which the older Lesser Himalayan rocks of the Baxa Group have been pushed southwards on top of the younger Siwalik Group.
Baxa Group: Lesser Himalayan rocks of Neoproterozoic to early Palaeozoic age, made of quartzite, phyllite and slate with thick dolomite and limestone (in Bhutan divided into the Phuntsholing, Manas and Pangsari Formations), weakly metamorphosed and folded; it hosts Bhutan''s dolomite, limestone and talc deposits.
Siwalik Group: Miocene to Pliocene synorogenic (molasse) sediments - sandstone, siltstone, mudstone and, higher up, conglomerate - eroded from the rising Himalaya and deposited by rivers in the foreland basin, then folded and thrust along the MFT. It is commonly divided into Lower, Middle and Upper Siwaliks.
Local geology: the project area is dominated by Siwalik rocks, which contain iron-stone bands. These are iron-rich sedimentary or diagenetic layers and concretions (siderite, goethite, hematite, limonite) in mudstone and sandstone; they are NOT banded iron formation, which is a Precambrian chemical sediment of alternating chert and iron oxide bands. The iron-stone bands carry the REE enrichment; the REE may sit in detrital heavy minerals (monazite, xenotime), in phosphates, or adsorbed on iron oxides and clays - which must be established by mineralogical study, because it controls processing.', null, '[{"point": "Regional: Bhutan''s tectonic zones from south - Siwalik Group (Sub-Himalaya) bounded by the Main Frontal Thrust to the south and the MBT to the north; Lesser Himalaya; MCT; Greater Himalaya; STD; Tethyan", "marks": 2}, {"point": "MBT: north-dipping thrust that carries the older Lesser Himalayan Baxa Group over (atop) the younger Siwalik Group", "marks": 2}, {"point": "Baxa Group: Neoproterozoic-early Palaeozoic Lesser Himalayan sediments - quartzite, phyllite, dolomite/ limestone (Phuntsholing, Manas, Pangsari Formations), low-grade metamorphism", "marks": 2}, {"point": "Siwalik Group: Miocene-Pliocene synorogenic molasse - sandstone, mudstone/ siltstone, conglomerate (Lower, Middle, Upper), eroded from the rising Himalaya and deposited in the foreland basin", "marks": 2}, {"point": "Local: area dominated by Siwalik rocks; iron-stone bands = sedimentary/ diagenetic iron-rich (siderite/ goethite/ hematite) beds or concretionary layers in mudstone/ sandstone - NOT banded iron formation (BIF is Precambrian chemical sediment of alternating chert and iron oxide); REE probably in phosphate/ heavy minerals or adsorbed on iron oxides - to be determined", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific geology written from general and web knowledge - a geologist must confirm it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geology2012-case1', 2, null, null, (select id from public.specialisations where code = 'geology'), null)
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
  values ('ME', 'passage', 'CASE 1
The Geological Survey of India (GSI) reports high enrichment of rare earth elements (REEs) in south-central Bhutan hosted within iron-stone band of the Siwalik Group. The REE content inside the iron-stone band is anomalously high (ca. 2600-10,000 ppm) compared to its average crustal abundance (ca. 6-8 ppm). To cross-check this unique enrichment of REEs within the synorogenic sediments and evaluate economic viability, the Department of Geology and Mines intends to undertake reconnaissance mapping first and then detailed exploration involving various stages. You are assigned as a principal investigator of this exploration project, outline and describe various stages (I, II, III, and even development phase) of exploration.
Your report should follow the outline below:
1. Introduction - what is the purpose of this project? why your department wants to undertake this project? where is the mineralized zone/area?
2. Geologic Setting (based on previous work) - Regional Geology: the Main Boundary thrust (MBT) that emplaces the Baxa Group atop the Siwalik Group; Baxa Group; Siwalik Group: synorogenic sediments. Local Geology: dominated by Siwalik Group; contains iron-stone bands (remember this is not banded iron formation); iron-stone bands host REEs.
3. Stage I: Reconnaissance study - preliminary mapping; grab iron-stone sample (at least three representative samples from bottom, middle, and top of the section).
Now whether to continue with next stages will depend on several things such as grade, thickness, strike extension of mineralized bands, proximity to the existing infrastructure, and so on.
4. Stage II: Detailed Mapping - stratigraphic section (bottom section, middle section, top section); surveying, geologic cross-section, tracing of iron-stone band; widely spaced boreholes (drilling); geochemical analyses (sampling).
5. Stage III - closely spaced boreholes; improved geologic cross section based on bore hole data; calculation of reserve (proven).
6. Stage IV: Developmental Phase

Report section 3: Stage I - reconnaissance study (preliminary mapping and grab sampling), and the factors that decide whether to go on to the next stages. (8 marks)', 'Stage I is a quick, low-cost check of the reported anomaly.
Desk study: collect and study the GSI report, existing geological maps, topographic sheets and satellite images, and plan field traverses.
Preliminary mapping: map the area at a small scale (about 1:50,000 to 1:25,000) along roads, streams and ridges, recording rock types, the position and attitude (strike and dip) of the iron-stone bands, structures (faults, folds) and GPS locations.
Grab sampling: collect at least three representative iron-stone samples from the bottom, middle and top of the Siwalik section (more where bands are thick), label them properly, and analyse them for the full REE suite (by ICP-MS or XRF) at a reliable laboratory, with duplicate and standard samples for quality control. A few samples go for mineralogy (XRD, microscopy).
Decision: the project moves to Stage II only if the results justify it - the grade (total REE oxide) confirms the anomaly, the bands are thick enough and continue along strike, the REE minerals are recoverable, and the area is reasonably close to roads, power and water, with no major environmental or social constraints (forest, protected areas, settlements).', null, '[{"point": "Desk study: GSI report, maps, satellite images; plan traverses", "marks": 1}, {"point": "Preliminary (reconnaissance) geological mapping at small scale (e.g. 1:50,000/ 1:25,000) along roads, streams and ridges: lithology, iron-stone bands, attitude, structure, GPS locations", "marks": 2}, {"point": "Grab sampling: at least three representative iron-stone samples from the bottom, middle and top of the section; proper labelling, chain of custody; analysis of REE by ICP-MS/ XRF at an accredited lab; check samples", "marks": 2}, {"point": "Go/no-go decision: grade (TREO %), thickness, strike extent and continuity of bands, mineralogy, proximity to infrastructure (roads, power, water), environment/ forest/ protected areas and communities, rough potential tonnage", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific geology written from general and web knowledge - a geologist must confirm it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geology2012-case1', 3, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
The Geological Survey of India (GSI) reports high enrichment of rare earth elements (REEs) in south-central Bhutan hosted within iron-stone band of the Siwalik Group. The REE content inside the iron-stone band is anomalously high (ca. 2600-10,000 ppm) compared to its average crustal abundance (ca. 6-8 ppm). To cross-check this unique enrichment of REEs within the synorogenic sediments and evaluate economic viability, the Department of Geology and Mines intends to undertake reconnaissance mapping first and then detailed exploration involving various stages. You are assigned as a principal investigator of this exploration project, outline and describe various stages (I, II, III, and even development phase) of exploration.
Your report should follow the outline below:
1. Introduction - what is the purpose of this project? why your department wants to undertake this project? where is the mineralized zone/area?
2. Geologic Setting (based on previous work) - Regional Geology: the Main Boundary thrust (MBT) that emplaces the Baxa Group atop the Siwalik Group; Baxa Group; Siwalik Group: synorogenic sediments. Local Geology: dominated by Siwalik Group; contains iron-stone bands (remember this is not banded iron formation); iron-stone bands host REEs.
3. Stage I: Reconnaissance study - preliminary mapping; grab iron-stone sample (at least three representative samples from bottom, middle, and top of the section).
Now whether to continue with next stages will depend on several things such as grade, thickness, strike extension of mineralized bands, proximity to the existing infrastructure, and so on.
4. Stage II: Detailed Mapping - stratigraphic section (bottom section, middle section, top section); surveying, geologic cross-section, tracing of iron-stone band; widely spaced boreholes (drilling); geochemical analyses (sampling).
5. Stage III - closely spaced boreholes; improved geologic cross section based on bore hole data; calculation of reserve (proven).
6. Stage IV: Developmental Phase

Report section 4: Stage II - detailed mapping (stratigraphic sections, surveying, geological cross-sections, tracing of the iron-stone band, widely spaced boreholes and geochemical sampling). (10 marks)', 'Stage II gives a reliable picture of the mineralised bands.
Detailed mapping and surveying: prepare a large-scale topographic base (1:5,000 to 1:2,000) with total station or DGPS, and map the area in detail. Measure stratigraphic sections through the bottom, middle and top parts of the Siwalik succession and log every iron-stone band (thickness, lithology, contacts).
Tracing the bands: follow each iron-stone band along strike by outcrop mapping, pits and trenches, measure its thickness and continuity, and locate faults that cut or repeat it; draw geological cross-sections across the bands.
Drilling: drill widely spaced boreholes (for example on section lines a few hundred metres apart) to test how far the bands continue down dip and whether the grade holds at depth; log the cores carefully.
Sampling and analysis: take systematic channel samples from trenches and core samples at regular intervals, analyse them for REE and associated elements (Fe, P, Th and U - REE deposits are often slightly radioactive), with blanks, duplicates and standards; carry out mineralogical studies and preliminary beneficiation tests.
Output: an inferred (and partly indicated) resource estimate and a recommendation whether Stage III is justified.', null, '[{"point": "Detailed large-scale mapping (1:5,000-1:2,000) with topographic survey (total station/ DGPS); measured stratigraphic sections in bottom, middle and top parts of the Siwaliks; log each iron-stone band", "marks": 3}, {"point": "Trace the iron-stone bands along strike by pitting, trenching and outcrop mapping; measure thickness and continuity; geological cross-sections", "marks": 2}, {"point": "Widely spaced boreholes (e.g. 200-400 m grid/ on section lines) to test the down-dip continuation; core logging and recovery", "marks": 2}, {"point": "Systematic channel/ core sampling and geochemical analysis (REE, Fe, P, Th/U - radioactivity), QA/QC; mineralogy and preliminary beneficiation tests", "marks": 2}, {"point": "Output: inferred/ indicated resource estimate and recommendation for Stage III", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific geology written from general and web knowledge - a geologist must confirm it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geology2012-case1', 4, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
The Geological Survey of India (GSI) reports high enrichment of rare earth elements (REEs) in south-central Bhutan hosted within iron-stone band of the Siwalik Group. The REE content inside the iron-stone band is anomalously high (ca. 2600-10,000 ppm) compared to its average crustal abundance (ca. 6-8 ppm). To cross-check this unique enrichment of REEs within the synorogenic sediments and evaluate economic viability, the Department of Geology and Mines intends to undertake reconnaissance mapping first and then detailed exploration involving various stages. You are assigned as a principal investigator of this exploration project, outline and describe various stages (I, II, III, and even development phase) of exploration.
Your report should follow the outline below:
1. Introduction - what is the purpose of this project? why your department wants to undertake this project? where is the mineralized zone/area?
2. Geologic Setting (based on previous work) - Regional Geology: the Main Boundary thrust (MBT) that emplaces the Baxa Group atop the Siwalik Group; Baxa Group; Siwalik Group: synorogenic sediments. Local Geology: dominated by Siwalik Group; contains iron-stone bands (remember this is not banded iron formation); iron-stone bands host REEs.
3. Stage I: Reconnaissance study - preliminary mapping; grab iron-stone sample (at least three representative samples from bottom, middle, and top of the section).
Now whether to continue with next stages will depend on several things such as grade, thickness, strike extension of mineralized bands, proximity to the existing infrastructure, and so on.
4. Stage II: Detailed Mapping - stratigraphic section (bottom section, middle section, top section); surveying, geologic cross-section, tracing of iron-stone band; widely spaced boreholes (drilling); geochemical analyses (sampling).
5. Stage III - closely spaced boreholes; improved geologic cross section based on bore hole data; calculation of reserve (proven).
6. Stage IV: Developmental Phase

Report section 5: Stage III - closely spaced boreholes, improved geological cross-sections from borehole data and calculation of the proven reserve. (8 marks)', 'Stage III is detailed exploration to prove the reserve.
Closely spaced drilling: drill infill boreholes on a close grid (for example 50-100 m, depending on how continuous the bands are) to define the exact boundaries, thickness and grade continuity of the mineralised bands; survey each hole.
Improved geological sections: use the borehole data to redraw cross-sections and longitudinal sections and build a three-dimensional model of the ore body, including faults; measure bulk density of the ore.
Reserve calculation: calculate tonnage and grade by the cross-section, polygon or block-model method (tonnage = area x thickness (volume) x bulk density; contained REE = tonnage x grade), above a chosen cut-off grade. Classify the result as proven (and probable) reserve according to a standard code (UNFC G1 detailed exploration, or JORC/ NI 43-101). Carry out pilot-scale beneficiation tests and a feasibility study (mining method, processing, costs, market prices, environment).', null, '[{"point": "Closely spaced drilling (infill, e.g. 50-100 m grid) to define the ore body boundaries, thickness and grade continuity; down-hole surveys", "marks": 3}, {"point": "Improved cross-sections and longitudinal sections from borehole data; 3D geological model; bulk density measurement", "marks": 2}, {"point": "Reserve calculation: cross-section/ polygon or block-model method (volume x density x grade); cut-off grade; classification proven/ probable (UNFC G1/ JORC); pilot beneficiation and pre-feasibility/ feasibility study", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific geology written from general and web knowledge - a geologist must confirm it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geology2012-case1', 5, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
The Geological Survey of India (GSI) reports high enrichment of rare earth elements (REEs) in south-central Bhutan hosted within iron-stone band of the Siwalik Group. The REE content inside the iron-stone band is anomalously high (ca. 2600-10,000 ppm) compared to its average crustal abundance (ca. 6-8 ppm). To cross-check this unique enrichment of REEs within the synorogenic sediments and evaluate economic viability, the Department of Geology and Mines intends to undertake reconnaissance mapping first and then detailed exploration involving various stages. You are assigned as a principal investigator of this exploration project, outline and describe various stages (I, II, III, and even development phase) of exploration.
Your report should follow the outline below:
1. Introduction - what is the purpose of this project? why your department wants to undertake this project? where is the mineralized zone/area?
2. Geologic Setting (based on previous work) - Regional Geology: the Main Boundary thrust (MBT) that emplaces the Baxa Group atop the Siwalik Group; Baxa Group; Siwalik Group: synorogenic sediments. Local Geology: dominated by Siwalik Group; contains iron-stone bands (remember this is not banded iron formation); iron-stone bands host REEs.
3. Stage I: Reconnaissance study - preliminary mapping; grab iron-stone sample (at least three representative samples from bottom, middle, and top of the section).
Now whether to continue with next stages will depend on several things such as grade, thickness, strike extension of mineralized bands, proximity to the existing infrastructure, and so on.
4. Stage II: Detailed Mapping - stratigraphic section (bottom section, middle section, top section); surveying, geologic cross-section, tracing of iron-stone band; widely spaced boreholes (drilling); geochemical analyses (sampling).
5. Stage III - closely spaced boreholes; improved geologic cross section based on bore hole data; calculation of reserve (proven).
6. Stage IV: Developmental Phase

Report section 6: Stage IV - the development phase. (8 marks)', 'Stage IV prepares the deposit for production if the feasibility study is positive.
Mine planning: choose the mining method (most likely open-pit benches for near-surface bands, or underground for deeper ones), design the pit or workings, and plan roads, power, water and the processing plant.
Approvals: obtain the mining lease and clearances under Bhutan''s mines and minerals law and rules, including environmental clearance based on an environmental impact assessment and environmental management plan, forestry clearance, and consultation with local communities.
Development work: build access roads, remove overburden, open benches or adits, build the beneficiation plant (REE minerals are concentrated and later separated), and design safe tailings storage. Because REE ores may contain thorium and uranium, radiation and waste management are needed.
Closure and monitoring: prepare a mine closure and land reclamation plan with a financial guarantee, monitor water, air and slope stability, and continue grade-control drilling and exploration to extend the reserve.', null, '[{"point": "Feasibility study and decision to mine; mine planning (open pit likely for near-surface bands), design, infrastructure (road, power, water)", "marks": 2}, {"point": "Approvals under Bhutan''s mining law and regulations: mining lease, environmental clearance (EIA, environmental management plan), forest clearance, community consultation", "marks": 2}, {"point": "Development work: access roads, benches/ adits, overburden removal, processing (beneficiation/ separation) plant, tailings management; radioactivity (Th/U) and waste handling", "marks": 2}, {"point": "Mine closure and reclamation plan, monitoring, safety; grade control/ production drilling and continued exploration", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific geology written from general and web knowledge - a geologist must confirm it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geology2012-case1', 6, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
Two recent seismic events (September 21, 2009 and September 18, 2011) were a wake-up call for Bhutan and a reminder that the country is located within an active seismic zone. Considering the scale of damage inflicted to lives and infrastructure by these moderate-sized earthquakes (magnitudes of 6.3 and 6.9, respectively), the Royal Government of Bhutan has realized the urgent need for seismic hazard assessment and zonation to re-evaluate building codes. The Department of Geology and Mines is instructed to take up seismic hazard assessment as a project of national urgency. The department has nominated you as a team leader to undertake this project immediately.
Describe methods you are going to adopt;
i) Installation of seismic network - present seismotectonic characterization; future historical record; crustal deformation
ii) Geodetic (GPS) measurement - monitor India-Asia convergence rate; decreasing convergence rate and seismic hazard
iii) Paleoseismologic study - date past earthquakes for estimating recurrence interval; seismic gap
iv) Mapping of active faults - presence of active faults increases seismic hazard; necessary for seismic zonation
v) Tectonic geomorphology - geomorphic indices

Describe method (i): installation of a seismic network - for present seismotectonic characterisation, a future historical record and crustal deformation. (10 marks)', 'A dense, modern seismic network is the backbone of seismic hazard assessment.
Design and installation: install broadband seismometers (to record small and distant earthquakes) and strong-motion accelerographs (to record strong shaking) at stations spread over the whole country, on bedrock where possible, with reliable power and real-time telemetry to a national data centre in the Department of Geology and Mines. Share data with neighbouring and international networks (India, Nepal, global networks) and train staff to run it.
Present seismotectonic characterisation: the network locates earthquakes accurately (epicentre and depth), gives their magnitudes and focal mechanisms, and so shows which structures are active today - the Main Himalayan Thrust and its splays (MFT, MBT), and transverse faults such as those in eastern Bhutan where the 2009 event occurred - and how often earthquakes of each size occur (magnitude-frequency relation).
Future historical record: Bhutan''s instrumental record is short and incomplete; a continuous, uniform catalogue built over the coming decades becomes the historical record future engineers and scientists will rely on. Strong-motion records also give the ground-motion attenuation relations and site-amplification data needed for zonation.
Crustal deformation: the distribution of seismicity with depth and the focal mechanisms show how and where the crust is deforming and releasing strain, which areas are locked or creeping, and feed directly into probabilistic seismic hazard maps and revised building codes.', null, '[{"point": "Network design: broadband seismometers and strong-motion accelerographs at well-spread stations across the country (bedrock sites, power/ telemetry), linked to a national data centre; cooperation with neighbouring networks", "marks": 3}, {"point": "Present seismotectonic characterisation: locate earthquakes (epicentre, depth), magnitudes, focal mechanisms - identify active structures (MFT, MBT, MHT, transverse faults), seismicity rates (Gutenberg-Richter a and b values)", "marks": 3}, {"point": "Future historical record: a continuous, homogeneous earthquake catalogue for Bhutan (until then the record is sparse); strong-motion data for attenuation/ ground-motion models and site amplification", "marks": 2}, {"point": "Crustal deformation: depth distribution and mechanisms show how the crust is deforming and where strain is released; input to probabilistic seismic hazard assessment and building codes", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific geology written from general and web knowledge - a geologist must confirm it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geology2012-case2', 1, null, null, (select id from public.specialisations where code = 'geology'), null)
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
  values ('ME', 'passage', 'CASE 2
Two recent seismic events (September 21, 2009 and September 18, 2011) were a wake-up call for Bhutan and a reminder that the country is located within an active seismic zone. Considering the scale of damage inflicted to lives and infrastructure by these moderate-sized earthquakes (magnitudes of 6.3 and 6.9, respectively), the Royal Government of Bhutan has realized the urgent need for seismic hazard assessment and zonation to re-evaluate building codes. The Department of Geology and Mines is instructed to take up seismic hazard assessment as a project of national urgency. The department has nominated you as a team leader to undertake this project immediately.
Describe methods you are going to adopt;
i) Installation of seismic network - present seismotectonic characterization; future historical record; crustal deformation
ii) Geodetic (GPS) measurement - monitor India-Asia convergence rate; decreasing convergence rate and seismic hazard
iii) Paleoseismologic study - date past earthquakes for estimating recurrence interval; seismic gap
iv) Mapping of active faults - presence of active faults increases seismic hazard; necessary for seismic zonation
v) Tectonic geomorphology - geomorphic indices

Describe method (ii): geodetic (GPS) measurement - to monitor the India-Asia convergence rate, and how the convergence rate relates to seismic hazard. (10 marks)', 'GPS (GNSS) geodesy measures how the ground moves, to a few millimetres per year.
Method: set up permanent continuous GPS stations and a denser set of campaign benchmarks re-measured every year or two, along profiles from the southern foothills to the high north, tied to the international reference frame (ITRF) and to stations in India and Tibet. Process the data to obtain the velocity of each site.
India-Asia convergence: India moves north-north-east towards Asia at about 40-50 mm/yr; part of this convergence is absorbed across the Himalaya. In Bhutan GPS studies show roughly 15-20 mm/yr of shortening across the range, lower than in Nepal, partly because the Shillong Plateau to the south absorbs some of it and the region rotates.
Convergence rate and seismic hazard: the velocities show where the Main Himalayan Thrust is locked (stuck) and building up elastic strain that will be released in future earthquakes. The slip deficit (convergence rate x years since the last great earthquake) estimates how much slip, and therefore what magnitude, a future earthquake could have. A decreasing (lower) convergence rate across a segment means strain builds up more slowly and great earthquakes recur less often, but the hazard is not removed: strain still accumulates and can be released in large events, so lower rates must not be read as safety. GPS can be complemented by InSAR (satellite radar) to map deformation in space.', null, '[{"point": "Network of permanent (continuous) GPS/ GNSS stations and campaign benchmarks across Bhutan, from the foothills to the north, tied to reference frames (ITRF) and stations in India/ Tibet", "marks": 3}, {"point": "Measure velocities (mm/yr) and the convergence/ shortening rate across the Himalaya (India-Asia about 40-50 mm/yr overall; about 15-20 mm/yr absorbed across the Bhutan Himalaya)", "marks": 3}, {"point": "Interpret: strain accumulation on the locked Main Himalayan Thrust (interseismic coupling, locking width); slip deficit = convergence rate x time since last great earthquake -> potential earthquake size", "marks": 2}, {"point": "Lower convergence rate across a segment means slower strain build-up and longer recurrence, but not no hazard - the deficit still accumulates; local rates/ rotations (e.g. Shillong Plateau absorbing part) must be measured; InSAR as a complement", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific geology written from general and web knowledge - a geologist must confirm it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geology2012-case2', 2, null, null, (select id from public.specialisations where code = 'geology'), null)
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
  values ('ME', 'passage', 'CASE 2
Two recent seismic events (September 21, 2009 and September 18, 2011) were a wake-up call for Bhutan and a reminder that the country is located within an active seismic zone. Considering the scale of damage inflicted to lives and infrastructure by these moderate-sized earthquakes (magnitudes of 6.3 and 6.9, respectively), the Royal Government of Bhutan has realized the urgent need for seismic hazard assessment and zonation to re-evaluate building codes. The Department of Geology and Mines is instructed to take up seismic hazard assessment as a project of national urgency. The department has nominated you as a team leader to undertake this project immediately.
Describe methods you are going to adopt;
i) Installation of seismic network - present seismotectonic characterization; future historical record; crustal deformation
ii) Geodetic (GPS) measurement - monitor India-Asia convergence rate; decreasing convergence rate and seismic hazard
iii) Paleoseismologic study - date past earthquakes for estimating recurrence interval; seismic gap
iv) Mapping of active faults - presence of active faults increases seismic hazard; necessary for seismic zonation
v) Tectonic geomorphology - geomorphic indices

Describe method (iii): palaeoseismological study - dating past earthquakes to estimate the recurrence interval, and the seismic gap. (10 marks)', 'Palaeoseismology studies prehistoric and historic earthquakes from the geological record, extending the short instrumental record back thousands of years.
Method: find places where active faults (for example the Main Frontal Thrust at the foot of the hills) have offset young sediments or created scarps; dig trenches across the scarps and log the walls in detail - faulted and folded layers, colluvial wedges shed after each rupture, and liquefaction features. Historical documents and earthquake damage to old dzongs, monasteries and buildings are also used.
Dating: date the layers just below and above each event horizon with radiocarbon (charcoal, organic soil) and optically stimulated luminescence (OSL) to bracket the date of each past earthquake, and measure the slip per event.
Recurrence interval: from the sequence of dated events and the slip per event (or slip rate) estimate the average recurrence interval of large earthquakes, their likely magnitudes (from rupture length and displacement) and the probability of the next one. In Bhutan, trenching has found evidence of great surface-rupturing earthquakes, and studies place the great 1714 earthquake at about magnitude 8.
Seismic gap: a segment of an active plate boundary or fault that has not had a large earthquake for a long time compared with its recurrence interval. Such a segment is storing strain and is considered likely to produce a future large earthquake; the Bhutan Himalaya has long been treated as such a gap, which is why this study is urgent.', null, '[{"point": "Identify sites on active faults (e.g. MFT scarps in the foothills) and excavate trenches across fault scarps; log faulted and folded layers, colluvial wedges, liquefaction features", "marks": 3}, {"point": "Date the events: radiocarbon (charcoal, organic matter), OSL, also historical records and damage to old dzongs/ buildings; event horizons -> dates of past large earthquakes and slip per event", "marks": 3}, {"point": "Recurrence interval from the dated events and slip/ slip rate; probability of the next event; magnitude from rupture length/ displacement (e.g. Bhutan evidence of great surface-rupturing events, 1714 earthquake ~M8)", "marks": 2}, {"point": "Seismic gap: segment of an active fault/ plate boundary with no large earthquake for a long time relative to its recurrence interval - high strain stored, high future hazard; Bhutan Himalaya long regarded as a gap", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific geology written from general and web knowledge - a geologist must confirm it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geology2012-case2', 3, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
Two recent seismic events (September 21, 2009 and September 18, 2011) were a wake-up call for Bhutan and a reminder that the country is located within an active seismic zone. Considering the scale of damage inflicted to lives and infrastructure by these moderate-sized earthquakes (magnitudes of 6.3 and 6.9, respectively), the Royal Government of Bhutan has realized the urgent need for seismic hazard assessment and zonation to re-evaluate building codes. The Department of Geology and Mines is instructed to take up seismic hazard assessment as a project of national urgency. The department has nominated you as a team leader to undertake this project immediately.
Describe methods you are going to adopt;
i) Installation of seismic network - present seismotectonic characterization; future historical record; crustal deformation
ii) Geodetic (GPS) measurement - monitor India-Asia convergence rate; decreasing convergence rate and seismic hazard
iii) Paleoseismologic study - date past earthquakes for estimating recurrence interval; seismic gap
iv) Mapping of active faults - presence of active faults increases seismic hazard; necessary for seismic zonation
v) Tectonic geomorphology - geomorphic indices

Describe method (iv): mapping of active faults - why active faults increase seismic hazard and why their mapping is necessary for seismic zonation. (10 marks)', 'An active fault is a fault that has moved in recent geological time (late Quaternary to Holocene) and is expected to move again.
Mapping methods: study satellite images, high-resolution digital elevation models (and LiDAR where possible) and aerial photographs for linear scarps, offset streams, ridges and river terraces, sag ponds and deformed alluvial fans; check them in the field, map them at large scale, and confirm and date movement by trenching (see palaeoseismology). Combine with seismicity and GPS data.
Why active faults increase hazard: they are the sources of future earthquakes; ground very close to them suffers the strongest shaking and, in large events, surface rupture that can tear apart buildings, roads, bridges, tunnels and dams; they also cause landslides and liquefaction in their vicinity.
Need for seismic zonation: the location, length, geometry, slip rate and maximum magnitude of each active fault are the basic input to seismic source models and probabilistic hazard maps, which define the seismic zones of the building code. Mapped faults also allow setback zones so that critical facilities (hydropower dams, hospitals, schools) are not built across or right next to them, and land-use planning in towns.', null, '[{"point": "Definition: fault that has moved in recent geological time (e.g. Holocene/ late Quaternary) and may move again", "marks": 1}, {"point": "Methods: remote sensing (satellite images, DEM/ LiDAR), aerial photographs, field mapping of scarps, offset terraces/ streams, deformed young deposits, trenching and dating; seismicity and GPS data", "marks": 3}, {"point": "Why they increase hazard: sources of future earthquakes, surface rupture, strong shaking near the fault (near-field), triggered landslides", "marks": 3}, {"point": "Use in zonation: fault location, length, slip rate and maximum magnitude are inputs to seismic source models and hazard maps; setback zones (no critical structures - dams, hospitals - across active faults); building code zones", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific geology written from general and web knowledge - a geologist must confirm it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geology2012-case2', 4, null, null, (select id from public.specialisations where code = 'geology'), null)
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
  values ('ME', 'passage', 'CASE 2
Two recent seismic events (September 21, 2009 and September 18, 2011) were a wake-up call for Bhutan and a reminder that the country is located within an active seismic zone. Considering the scale of damage inflicted to lives and infrastructure by these moderate-sized earthquakes (magnitudes of 6.3 and 6.9, respectively), the Royal Government of Bhutan has realized the urgent need for seismic hazard assessment and zonation to re-evaluate building codes. The Department of Geology and Mines is instructed to take up seismic hazard assessment as a project of national urgency. The department has nominated you as a team leader to undertake this project immediately.
Describe methods you are going to adopt;
i) Installation of seismic network - present seismotectonic characterization; future historical record; crustal deformation
ii) Geodetic (GPS) measurement - monitor India-Asia convergence rate; decreasing convergence rate and seismic hazard
iii) Paleoseismologic study - date past earthquakes for estimating recurrence interval; seismic gap
iv) Mapping of active faults - presence of active faults increases seismic hazard; necessary for seismic zonation
v) Tectonic geomorphology - geomorphic indices

Describe method (v): tectonic geomorphology - the use of geomorphic indices. (10 marks)', 'Tectonic geomorphology studies landforms that are created or changed by active tectonics, to find where the crust is rising or being faulted and how fast. It is quick and inexpensive using digital elevation models, satellite images and GIS, followed by field checks.
Geomorphic indices commonly used:
- Mountain-front sinuosity (Smf = length of the mountain front along its foot / straight-line length): values near 1 mean straight, active fault-bounded fronts.
- Valley floor width-to-height ratio (Vf): low values mean narrow V-shaped valleys cut by rivers in rapidly uplifting areas.
- Stream length-gradient index (SL) and channel steepness (ksn) with river longitudinal profiles: anomalously steep reaches and knickpoints mark active faults or uplift.
- Hypsometric integral (HI): high values indicate young, little-eroded, uplifting landscapes.
- Drainage basin asymmetry factor (AF): shows tectonic tilting of a basin.
- Basin elongation ratio and deformed or uplifted river terraces, which can be dated to give uplift and incision rates.
Interpretation and output: the indices are combined into a relative index of active tectonics and mapped across the country; together with the seismic network, GPS, palaeoseismology and active fault maps, they identify the most active zones and feed into the seismic hazard zonation and building code revision.', null, '[{"point": "Tectonic geomorphology: study of landforms produced/ modified by active tectonics to find where and how fast uplift and faulting occur", "marks": 2}, {"point": "Geomorphic indices (any four with meaning): stream length-gradient index (SL), mountain-front sinuosity (Smf), valley floor width-to-height ratio (Vf), hypsometric integral (HI), drainage basin asymmetry factor (AF), steepness index (ksn)/ river longitudinal profiles and knickpoints, basin elongation (Bs)", "marks": 4}, {"point": "Interpretation: straight mountain fronts, low Vf (V-shaped valleys), high SL/ ksn, high HI indicate active uplift; tilting from AF; uplifted and deformed river terraces dated to give uplift rates", "marks": 2}, {"point": "Output: map of relative tectonic activity (index of active tectonics) using GIS/ DEM, combined with other methods for zonation", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'geology'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific geology written from general and web knowledge - a geologist must confirm it before publishing."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Geology): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Geology", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-geology2012-case2', 5, null, null, (select id from public.specialisations where code = 'geology'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q5';
commit;

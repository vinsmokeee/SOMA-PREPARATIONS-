-- ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'dental-surgery', 'Dental Surgery' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'dental-surgery') is null then raise exception 'unknown specialisation dental-surgery'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Root development in permanent dentition except third molar is completed by age', null, 'Roots of all permanent teeth except third molars are complete by about 14-16 years (second molars last), so by 16 years.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '16 year', true, 1), ('B', '12 year', false, 2), ('C', '18 year', false, 3), ('D', '14 year', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The first sensation to be lost following administration of LA', null, 'Small unmyelinated pain fibres are blocked first; the order is pain, temperature, touch, pressure, proprioception/motor.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'proprioception', false, 1), ('B', 'pressure', false, 2), ('C', 'temperature', false, 3), ('D', 'pain', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Order of setting of GIC', null, 'GIC sets by acid attack and ion migration (leaching of Ca and Al), then gelation (calcium polyacrylate) and later hardening/maturation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'migration gelation , post setting contraction', true, 1), ('B', 'post setting contraction, gelation, migration', false, 2), ('C', 'none of above', false, 3), ('D', 'gelation , migration, post setting contraction', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The commonest site of oral keratoacanthoma', null, 'Oral keratoacanthoma occurs mainly on the lip (lower lip, sun-exposed).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'palate', false, 1), ('B', 'tongue', false, 2), ('C', 'buccal mucosa', false, 3), ('D', 'lip', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a deep wound, width is more than depth. It is a', null, 'A slash (cut) is longer and wider than it is deep; a stab wound is deeper than it is wide.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'puncture', false, 1), ('B', 'laceration', false, 2), ('C', 'slash', true, 3), ('D', 'stab wound', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When does TMJ start developing in utero', null, 'The TMJ starts to develop at about the 10th week in utero (condylar and glenoid blastemas).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '10th week', true, 1), ('B', '29 week', false, 2), ('C', '2nd week', false, 3), ('D', '20th week', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When pins are used in amalgam, strength of amalgam', null, 'Pins weaken amalgam (lower tensile and compressive strength) and increase microleakage.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'decreases', true, 1), ('B', 'increases slightly', false, 2), ('C', 'remains same', false, 3), ('D', 'increases drastically', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Adams clasp is known by many synonyms EXCEPT', null, 'Adams clasp is also called the Liverpool, universal or modified arrowhead clasp; the Jackson clasp is a different (crib) clasp.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Liverpool clasp', false, 1), ('B', 'Modified arrowhead clasp', false, 2), ('C', 'Universal clasp', false, 3), ('D', 'Jackson’s clasp', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In inflammation of periodontal tissue, oedema is most likely responsible for', null, 'Oedema (fluid in the connective tissue) swells the gingiva and changes its contour (rolled, enlarged margins); colour change is from vascular changes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'alteration in colour of free gingiva', false, 1), ('B', 'alteration in contour of free gingiva', true, 2), ('C', 'presence of pain', false, 3), ('D', 'bone loss', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The characteristic lesion of herpes virus infections on the skin or mucous membrane in humans is', null, 'Herpes simplex and zoster produce vesicles that rupture into ulcers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'tumefaction', false, 1), ('B', 'hyperkeratosis', false, 2), ('C', 'vesicles', true, 3), ('D', 'necrosis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The total volume of free water in an average human being is', null, 'Total body water is about 60% of body weight: about 42 L in a 70 kg adult (nearest option 40 L).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '30 L', false, 1), ('B', '60 L', false, 2), ('C', '50 L', false, 3), ('D', '40 L', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following cysts occurs in an extraosseous location?', null, 'The nasoalveolar (nasolabial) cyst lies in the soft tissue of the upper lip/nasal ala, outside bone.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Median palatal', false, 1), ('B', 'Nasoalveolar', true, 2), ('C', 'Globulomaxillary', false, 3), ('D', 'Nasopalatine', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The planned and progressive extraction procedure popularized by Nance during the 1940s in the United States of America involves', null, 'Serial extraction (popularised by Nance) removes selected primary teeth (canines, first molars) and then the first premolars.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'extraction of some permanent teeth', false, 1), ('B', 'extraction of some primary teeth', false, 2), ('C', 'extraction of some canines and molars', false, 3), ('D', 'extraction of some primary and permanent teeth', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most common sequence of eruption of permanent maxillary teeth is', null, 'Common maxillary sequence: 6-1-2-4-3-5-7-8 (canine erupts after the first premolar in the maxilla); option d is the mandibular sequence.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2-3-1-6-7-5-4-8', false, 1), ('B', '1-6-2-3-4-7-5-8', false, 2), ('C', '6-1-2-4-3-5-7-8', true, 3), ('D', '6-1-2-3-4-5-7-8', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is the most commonly used fixative in diagnostic pathology?', null, '10% neutral buffered formalin (formaldehyde) is the routine fixative.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Picric acid', false, 1), ('B', 'Ethyl alcohol', false, 2), ('C', 'Formaldehyde', true, 3), ('D', 'Mercuric chloride', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Severe throbbing tooth pain which increases when the patient bends or lies down is a symptom of', null, 'Throbbing pain worse on lying down or bending (raised pulpal pressure) is typical of acute suppurative pulpitis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'late stage of acute pulpitis (acute suppurative pulpitis).', true, 1), ('B', 'pulp hyperemia', false, 2), ('C', 'chronic pulpitis (chronic ulcerative pulpitis).', false, 3), ('D', 'a pulp polyp (chronic hyperplastic pulpitis).', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is most resistant to antiseptics', null, 'Prions are the most resistant agents to antiseptics and disinfectants (more than spores).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'spore', false, 1), ('B', 'cyst', false, 2), ('C', 'fungus', false, 3), ('D', 'prion', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The most appropriate indication for double gloving is', null, 'Double gloving is indicated by the procedure (long surgical procedures, sharp instruments, bone work), not by the patient.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'patient-specific', false, 1), ('B', 'procedure-specific', true, 2), ('C', 'for a procedure on a patient with AIDS', false, 3), ('D', 'for a procedure that requires a high degree of tactile sensitivity', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The preconditioning of all ceramic restoration prior to bonding is achieved by', null, 'Glass (silica-based) ceramics are etched with hydrofluoric acid, then silanated, before bonding.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'etching with phosphoric acid and degrease with acetone', false, 1), ('B', 'roughening surface with diamond bur', false, 2), ('C', 'acid etching with hydrofluoric acid', true, 3), ('D', 'sand blasting', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Endodontic treatment can be mainly divided into three phases EXCEPT', null, 'The three phases are biomechanical preparation (cleaning and shaping), disinfection and obturation; periapical surgery is not one of them.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'biomechanical preparation', false, 1), ('B', 'disinfection', false, 2), ('C', 'periapical surgery', true, 3), ('D', 'obturation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When 2 teeth have reversed their position, it is', null, 'Two teeth that have exchanged positions are transposed (transposition).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'misplaced', false, 1), ('B', 'transposed', true, 2), ('C', 'imbrications', false, 3), ('D', 'interchange', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is a possible cause for the low density radiograph (light film)', null, 'A cold (or exhausted) developer under-develops the film, giving a light (low-density) radiograph.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'cold developer', true, 1), ('B', 'improper safety light', false, 2), ('C', 'excessive developing time', false, 3), ('D', 'over exposure', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on tooth wear.

a) What is meant by tooth wear (regressive dental changes)? (0.5 marks)', 'a) Tooth wear (regressive changes of the teeth) is the gradual, non-carious loss of enamel and dentine by attrition, abrasion and erosion (and abfraction); some wear is physiological with age, excessive wear is pathological.', null, '[{"point": "Tooth wear: non-carious, progressive loss of tooth hard tissue (regressive changes) by attrition, abrasion, erosion (and abfraction)", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 0.5,
    54, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2015-s1', 1, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 0.5, 1 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on tooth wear.

b) Describe attrition. (1.5 marks)', 'b) Attrition is wear caused by tooth-to-tooth contact during mastication and parafunction (bruxism). It affects the occlusal and incisal surfaces and proximal contacts, giving flat, polished facets that match on opposing teeth; it increases with age, coarse diet and bruxism.', null, '[{"point": "Attrition: physiological/pathological wear by tooth-to-tooth contact; occlusal and incisal facets, flat shiny surfaces, matching facets; bruxism, age", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2015-s1', 2, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on tooth wear.

c) Describe abrasion. (1.5 marks)', 'c) Abrasion is wear caused by an external mechanical agent other than teeth - most often incorrect horizontal tooth brushing with a hard brush and abrasive paste, giving sharp V-shaped notches at the cervical area (canines and premolars); also habits such as pipe smoking, opening hair pins or cracking nuts, and clasps of dentures.', null, '[{"point": "Abrasion: wear by an external mechanical agent; cervical V-shaped notches from horizontal brushing, hard brush/abrasive paste; pipe, hairpin, nut cracking", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2015-s1', 3, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on tooth wear.

d) Describe erosion. (1.5 marks)', 'd) Erosion is the chemical loss of tooth substance by acids not produced by bacteria - extrinsic (soft drinks, citrus fruit, wine, industrial acids) or intrinsic (gastric reflux, vomiting in bulimia). Surfaces are smooth, shallow, saucer-shaped and glazed, without facets; palatal surfaces of upper anterior teeth in gastric erosion, labial surfaces with dietary acids; amalgam restorations stand above the surrounding tooth.', null, '[{"point": "Erosion: chemical dissolution of hard tissue by non-bacterial acids; smooth, shallow, rounded lesions (palatal of upper incisors with reflux/vomiting, labial with dietary acids), restorations standing proud", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1.5,
    162, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2015-s1', 4, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S1d', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S1d' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1d';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1d';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on neoplasia.

a) What do you mean by neoplasia? (1 mark)', 'a) Neoplasia means "new growth": an abnormal mass of tissue whose growth exceeds and is uncoordinated with that of normal tissue and persists in the same excessive manner after the stimulus that caused it has stopped (Willis). The cells have lost normal growth control and are autonomous.', null, '[{"point": "Neoplasia: abnormal, uncoordinated, excessive and autonomous growth of tissue that persists after the stimulus stops (Willis)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2015-s3', 1, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on neoplasia.

b) Differentiate between malignant and benign neoplasms with a minimum of five points. (4 marks)', 'b) Benign vs malignant: (1) Growth - benign slow, may stop; malignant rapid, progressive. (2) Borders - benign usually encapsulated, well circumscribed and expansile; malignant not encapsulated, poorly defined. (3) Invasion - benign does not invade surrounding tissue; malignant infiltrates and destroys it (bone, nerves, vessels). (4) Metastasis - benign never; malignant spreads by lymphatics, blood and seeding. (5) Differentiation - benign well differentiated, resembles the parent tissue, few normal mitoses; malignant shows anaplasia: pleomorphism, hyperchromatic large nuclei, high N:C ratio, abnormal mitoses. (6) Recurrence after excision - rare in benign, common in malignant. (7) Effect on the host - benign usually harmless unless pressing on a vital structure; malignant causes ulceration, haemorrhage, necrosis, cachexia and death if untreated. Examples: pleomorphic adenoma, fibroma (benign); squamous cell carcinoma, osteosarcoma (malignant).', null, '[{"point": "At least five differences: rate of growth, encapsulation/borders, invasion, metastasis, differentiation and anaplasia (pleomorphism, mitoses), recurrence, effect on host/prognosis, necrosis and haemorrhage", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2015-s3', 2, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on dental radiography.

a) Draw a well-labelled schematic diagram to show how radiation is produced in a dental x-ray machine. (3 marks)', 'a) Schematic of the dental x-ray tube: an evacuated glass tube inside a lead-lined, oil-filled tube head. Cathode (negative): a tungsten filament heated by the low-voltage (filament, mA) circuit gives off electrons by thermionic emission; a molybdenum focusing cup directs them. A high potential difference (60-70 kVp, step-up transformer) accelerates the electrons across the tube to the anode (positive): a tungsten target set in a copper stem (to conduct heat), where the electrons strike the focal spot. Over 99% of their energy becomes heat; under 1% becomes x-rays - bremsstrahlung (braking) radiation and characteristic radiation. The beam leaves through an unleaded glass window, passes the aluminium filter (removes soft rays) and the lead collimator, and exits through the position-indicating device (cone) to the patient. Labels: filament, focusing cup, cathode, target, anode, copper stem, vacuum, electron stream, x-ray beam, window, filter, collimator, PID, oil, transformers.', null, '[{"point": "Diagram of the x-ray tube: glass envelope with vacuum, cathode (tungsten filament heated by low-voltage circuit, molybdenum focusing cup), anode (tungsten target in copper stem, focal spot), high-voltage (kVp) circuit, electrons accelerated to the target, x-rays (bremsstrahlung and characteristic) through the window, oil/ tube housing, aluminium filter, collimator, PID/cone", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2015-s4', 1, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on dental radiography.

b) What are the various ways to prevent or minimise radiation hazards to both the patient and the operator? (2 marks)', 'b) Protection (ALARA - as low as reasonably achievable). Patient: take radiographs only when clinically justified (selection criteria, history of previous films); use fast (E/F-speed) film or digital sensors; rectangular collimation and a long PID; proper filtration (≥ 1.5-2.5 mm Al); correct exposure factors; film holders and good technique to avoid retakes; lead apron and thyroid collar (especially children and pregnant women); proper processing. Operator: never hold the film or the tube head; stand at least 2 m (6 ft) from the tube, at 90-135° to the primary beam, or behind a protective barrier/lead screen; wear personal dosimeters; regular checks of equipment for leakage; follow the national radiation regulations.', null, '[{"point": "Patient: justification (selection criteria), fast film/digital receptors, rectangular collimation, filtration, long PID, correct kVp/mA/time, lead apron and thyroid collar, avoid retakes, good technique; operator: distance (≥ 2 m) and position (90-135° to the beam), shielding/barrier, never hold the film or tube, dosimetry badges, equipment checks (ALARA)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2015-s4', 2, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A middle-aged woman, after seeing a doctor and a dental hygienist, comes to your clinic for a second opinion about her right-sided facial pain, which also involves the area around the ear. She has been to an ophthalmologist for a "funny eye feeling" on the same side, but he gave her a clean chit. The present condition also gives her jaw pain, a sagging corner of the mouth and tongue numbness on the same side. Orally, she also complains of frequent halitosis. The hygienist prescribed some medications two days ago, to no avail. Apart from a cough 10 days ago, her medical history is non-contributory. On dental examination, plaque was minimal; tooth 36 was carious with a buccal sinus tract. All soft tissues in the oral cavity were within normal limits.

(i) In your assessment of the case, what is her chief complaint and why? (1+1)
(ii) What is your differential diagnosis? (4)
(iii) How would you reach a definite diagnosis in this case? (2) (8 marks)', '(i) Her chief complaint is pain on the right side of the face around the ear together with weakness (sagging corner of the mouth) of the same side - this is what made her seek several opinions and it has not improved with the hygienist''s medicines. The halitosis and the carious 36 with a sinus are additional findings rather than the reason for this visit.
(ii) Differential diagnosis of an acute unilateral facial weakness with pain: Bell''s palsy (idiopathic lower motor neurone facial palsy, often after a viral illness - here the cough 10 days earlier); Ramsay Hunt syndrome (herpes zoster oticus: ear pain, vesicles in the ear or palate); stroke or other upper motor neurone lesion (forehead spared); tumours - parotid malignancy, acoustic neuroma or other cerebellopontine-angle lesion; otitis media/mastoiditis or cholesteatoma; Lyme disease, Guillain-Barré syndrome, sarcoidosis; and, for the pain alone, trigeminal neuralgia, TMJ disorder or referred odontogenic pain from the infected 36.
(iii) Definite diagnosis is clinical and by exclusion: test the facial muscles (raise eyebrows, close eyes, smile, puff cheeks) - involvement of the forehead means a lower motor neurone lesion; grade it (House-Brackmann); examine the ear canal, palate and tongue for vesicles; test taste, hearing (stapedius - hyperacusis), tear secretion and the other cranial nerves; check blood pressure and blood sugar; MRI/CT if there are atypical signs, other nerve palsies or no recovery in 3-4 months; electroneurography/EMG for prognosis; a radiograph of 36 to deal with the dental source.', null, '[{"point": "(i) Chief complaint: right-sided facial pain (around the ear) with drooping of the mouth corner - it is what brought her and has not responded to treatment; the carious 36 and halitosis are secondary findings", "marks": 2}, {"point": "(ii) Bell''s palsy (idiopathic facial nerve palsy); Ramsay Hunt syndrome (herpes zoster oticus); stroke/ upper motor neurone lesion; tumour (parotid, acoustic neuroma/cerebellopontine angle); otitis media/mastoiditis; Lyme disease, GBS; trigeminal neuralgia/ TMD and odontogenic pain from 36", "marks": 4}, {"point": "(iii) Clinical examination of facial nerve function (forehead involved = LMN, House-Brackmann grade), ear and eye examination for vesicles, taste, hearing, other cranial nerves; exclusion: imaging (MRI/CT) if atypical, blood tests (sugar, serology), EMG/nerve conduction; dental cause excluded by radiograph of 36", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2015-case1', 1, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A middle-aged woman, after seeing a doctor and a dental hygienist, comes to your clinic for a second opinion about her right-sided facial pain, which also involves the area around the ear. She has been to an ophthalmologist for a "funny eye feeling" on the same side, but he gave her a clean chit. The present condition also gives her jaw pain, a sagging corner of the mouth and tongue numbness on the same side. Orally, she also complains of frequent halitosis. The hygienist prescribed some medications two days ago, to no avail. Apart from a cough 10 days ago, her medical history is non-contributory. On dental examination, plaque was minimal; tooth 36 was carious with a buccal sinus tract. All soft tissues in the oral cavity were within normal limits.

(iv) Having reached a diagnosis, list some clinical features of this case. (5)
(v) What are the extracranial and intracranial causes of such a disease? (6) (11 marks)', '(iv) Clinical features of Bell''s palsy (right side): sudden onset over hours to 2-3 days, often after a viral illness; weakness of the whole of one side of the face including the forehead (lower motor neurone) - no wrinkling of the forehead, the eye cannot close (Bell''s phenomenon: the eyeball rolls up), watering or dryness of the eye ("funny eye feeling"); flattened nasolabial fold, drooping corner of the mouth, drooling of saliva, food collecting between cheek and teeth, difficulty whistling and puffing the cheeks; loss or change of taste on the anterior two-thirds of the tongue (felt as numbness); hyperacusis; pain or ache behind the ear and in the jaw.
(v) Causes of facial nerve palsy - Intracranial: cerebrovascular accident (stroke - usually upper motor neurone, forehead spared), brainstem lesions, tumours (acoustic neuroma, meningioma of the cerebellopontine angle), multiple sclerosis, meningitis, fracture of the base of the skull/ temporal bone, Guillain-Barré syndrome. Extracranial: idiopathic (Bell''s palsy, probably herpes simplex reactivation), herpes zoster oticus (Ramsay Hunt), otitis media, mastoiditis, cholesteatoma, parotid tumours and parotid or ear surgery, facial trauma and lacerations, iatrogenic - local anaesthetic deposited in the parotid during an inferior alveolar nerve block (transient), Lyme disease, sarcoidosis (Heerfordt syndrome), HIV, diabetes mellitus, pregnancy, hypertension.', null, '[{"point": "(iv) Bell''s palsy features: sudden onset (within 48-72 h) unilateral facial weakness including the forehead, loss of forehead wrinkles, inability to close the eye (Bell''s phenomenon - eye rolls up), epiphora/ dry eye, flattened nasolabial fold, drooping mouth corner, drooling, food collecting in the vestibule, loss of taste in the anterior two-thirds of the tongue, hyperacusis, pain behind the ear", "marks": 5}, {"point": "(v) Intracranial: stroke/ cerebrovascular accident, tumours (acoustic neuroma, CPA, brainstem), multiple sclerosis, meningitis, skull base fracture, Guillain-Barré", "marks": 3}, {"point": "(v) Extracranial: Bell''s palsy, herpes zoster (Ramsay Hunt), otitis media/mastoiditis, parotid tumours and parotid surgery, trauma to face/ temporal bone, iatrogenic (inferior alveolar block into the parotid), Lyme disease, sarcoidosis (Heerfordt), diabetes, pregnancy", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 11,
    1188, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2015-case1', 2, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.5, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A middle-aged woman, after seeing a doctor and a dental hygienist, comes to your clinic for a second opinion about her right-sided facial pain, which also involves the area around the ear. She has been to an ophthalmologist for a "funny eye feeling" on the same side, but he gave her a clean chit. The present condition also gives her jaw pain, a sagging corner of the mouth and tongue numbness on the same side. Orally, she also complains of frequent halitosis. The hygienist prescribed some medications two days ago, to no avail. Apart from a cough 10 days ago, her medical history is non-contributory. On dental examination, plaque was minimal; tooth 36 was carious with a buccal sinus tract. All soft tissues in the oral cavity were within normal limits.

(vi) What would be your treatment for this case? (4)
(vii) What are its prognosis and some possible residual effects? (1+2) (7 marks)', '(vi) Refer and manage jointly with a physician/ENT or neurologist. Start oral corticosteroid as early as possible, ideally within 72 hours of onset - e.g. prednisolone about 1 mg/kg (50-60 mg) daily for 5-10 days, tapering; an antiviral (aciclovir or valaciclovir) may be added with the steroid in severe or complete palsy and is essential if Ramsay Hunt syndrome is suspected. Protect the eye: artificial tears by day, lubricating ointment and taping or an eye pad at night, glasses outdoors (prevents corneal ulcer). Analgesics for the ear and jaw pain; facial muscle exercises, massage and physiotherapy; reassurance. Review regularly; refer for imaging if there is no recovery by 3-4 months. Treat the carious 36 with the buccal sinus (root canal treatment or extraction) and the halitosis separately.
(vii) Prognosis: good - about 70-85% of patients recover fully, most within 3 weeks to 3 months; recovery is better with incomplete palsy, younger age and early steroid treatment, poorer with complete palsy, age over 60, hypertension, diabetes or Ramsay Hunt. Residual effects: persistent facial weakness and asymmetry; synkinesis (e.g. eye closing when smiling) from aberrant regeneration; "crocodile tears" (tearing while eating - gustatory lacrimation); muscle contracture and hemifacial spasm; altered taste; exposure keratitis if the eye was not protected.', null, '[{"point": "(vi) Oral corticosteroid within 72 h (e.g. prednisolone 50-60 mg/day for 5-10 days, tapering or about 1 mg/kg), antiviral (aciclovir/valaciclovir) with the steroid in severe cases; eye care - lubricating drops, ointment and taping/eye patch at night, protective glasses; facial exercises/ physiotherapy, analgesics; refer to a physician/ENT/neurologist; treat 36 (root canal treatment or extraction) separately", "marks": 4}, {"point": "(vii) Prognosis good: about 70-85% recover completely (most within 3 weeks to 3 months), better with incomplete palsy and early steroids", "marks": 1}, {"point": "(vii) Residual effects: persistent weakness/ asymmetry, synkinesis (eye closes when smiling), crocodile tears (gustatory lacrimation), contracture, hemifacial spasm, taste change, exposure keratitis", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2015-case1', 3, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A middle-aged woman, after seeing a doctor and a dental hygienist, comes to your clinic for a second opinion about her right-sided facial pain, which also involves the area around the ear. She has been to an ophthalmologist for a "funny eye feeling" on the same side, but he gave her a clean chit. The present condition also gives her jaw pain, a sagging corner of the mouth and tongue numbness on the same side. Orally, she also complains of frequent halitosis. The hygienist prescribed some medications two days ago, to no avail. Apart from a cough 10 days ago, her medical history is non-contributory. On dental examination, plaque was minimal; tooth 36 was carious with a buccal sinus tract. All soft tissues in the oral cavity were within normal limits.

(viii) Name the VIIth cranial nerve. Is it a motor or a sensory nerve? (1+1)
(ix) List the nerves that supply the tongue. (5) (7 marks)', '(viii) The VIIth cranial nerve is the facial nerve. It is a mixed nerve: mainly motor (muscles of facial expression, stapedius, posterior belly of digastric, stylohyoid), with sensory fibres for taste from the anterior two-thirds of the tongue (chorda tympani) and parasympathetic secretomotor fibres to the lacrimal, submandibular and sublingual glands.
(ix) Nerve supply of the tongue - Motor: hypoglossal nerve (XII) to all intrinsic and extrinsic muscles except palatoglossus, which is supplied by the vagus through the pharyngeal plexus. Anterior two-thirds: general sensation by the lingual nerve (branch of the mandibular division of the trigeminal, V3); taste by the chorda tympani (facial nerve, VII), which travels with the lingual nerve. Posterior one-third (including the circumvallate papillae): general sensation and taste by the glossopharyngeal nerve (IX). The posterior-most part near the epiglottis: internal laryngeal branch of the vagus (X). Sympathetic (vasomotor) fibres come from the plexus around the lingual artery.', null, '[{"point": "(viii) Facial nerve; a mixed nerve - mainly motor (muscles of facial expression) with sensory (taste - chorda tympani) and parasympathetic (secretomotor) fibres", "marks": 2}, {"point": "(ix) Motor: hypoglossal (all muscles except palatoglossus); palatoglossus by vagus (pharyngeal plexus)", "marks": 1.5}, {"point": "(ix) Anterior two-thirds: general sensation - lingual nerve (V3); taste - chorda tympani (VII)", "marks": 2}, {"point": "(ix) Posterior third: glossopharyngeal (general sensation and taste, including circumvallate papillae); root near epiglottis: internal laryngeal branch of vagus", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2015-case1', 4, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A middle-aged woman, after seeing a doctor and a dental hygienist, comes to your clinic for a second opinion about her right-sided facial pain, which also involves the area around the ear. She has been to an ophthalmologist for a "funny eye feeling" on the same side, but he gave her a clean chit. The present condition also gives her jaw pain, a sagging corner of the mouth and tongue numbness on the same side. Orally, she also complains of frequent halitosis. The hygienist prescribed some medications two days ago, to no avail. Apart from a cough 10 days ago, her medical history is non-contributory. On dental examination, plaque was minimal; tooth 36 was carious with a buccal sinus tract. All soft tissues in the oral cavity were within normal limits.

(x) Define halitosis. How many types are there, and how would you treat this common condition? (1+6) (7 marks)', 'Halitosis is an unpleasant, offensive odour of the breath exhaled through the mouth; in about 80-90% of cases it comes from the mouth, mainly volatile sulphur compounds (hydrogen sulphide, methyl mercaptan) made by anaerobic bacteria on the tongue and in periodontal pockets.
Types (Miyazaki and Yaegaki classification): (1) Genuine halitosis - (a) physiological (morning breath, from the back of the tongue, foods such as garlic and onion, smoking, fasting) and (b) pathological - oral (tongue coating, periodontitis, caries and infected teeth like 36 with a sinus, food impaction, dentures, dry mouth, ulcers) and extra-oral (sinusitis, tonsillitis, respiratory infection - her recent cough, gastro-oesophageal reflux, diabetes (acetone), kidney (ammonia) or liver failure). (2) Pseudo-halitosis - no odour is detected by others but the patient believes it exists. (3) Halitophobia - the patient still believes he or she has bad breath after successful treatment.
Treatment (treatment needs TN-1 to TN-5): explain and give oral hygiene instruction - brushing, flossing and tongue scraping/cleaning; professional scaling and root planing; treat caries and infected teeth (36), remove food traps, clean dentures; antimicrobial and odour-neutralising mouthwashes (chlorhexidine 0.12-0.2%, cetylpyridinium chloride, zinc-containing rinses); treat dry mouth (water, sugar-free gum, saliva substitutes); stop smoking; refer to a physician/ENT for extra-oral causes; reassurance and, for pseudo-halitosis and halitophobia, counselling and referral to a psychologist.', null, '[{"point": "Definition: an unpleasant or offensive odour of the exhaled breath (from the mouth), mostly from volatile sulphur compounds", "marks": 1}, {"point": "Types (Miyazaki): genuine halitosis - physiological and pathological (oral and extra-oral); pseudo-halitosis; halitophobia", "marks": 3}, {"point": "Treatment: find and treat the cause - oral hygiene instruction, tongue cleaning, scaling/periodontal treatment, treat caries (e.g. 36 with a sinus), dentures; chlorhexidine/zinc/CPC mouthwashes; fluids, sugar-free gum; refer for ENT, respiratory, GI, diabetic, renal or liver causes; counselling for pseudo-halitosis and halitophobia (treatment needs TN 1-5)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2015-case1', 5, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
A middle-aged woman, after seeing a doctor and a dental hygienist, comes to your clinic for a second opinion about her right-sided facial pain, which also involves the area around the ear. She has been to an ophthalmologist for a "funny eye feeling" on the same side, but he gave her a clean chit. The present condition also gives her jaw pain, a sagging corner of the mouth and tongue numbness on the same side. Orally, she also complains of frequent halitosis. The hygienist prescribed some medications two days ago, to no avail. Apart from a cough 10 days ago, her medical history is non-contributory. On dental examination, plaque was minimal; tooth 36 was carious with a buccal sinus tract. All soft tissues in the oral cavity were within normal limits.

(xi) What are the possible ways to control dental plaque? (4)
(xii) When does tooth 36 erupt, and is it an accessional tooth? Enumerate the treatment options for this diseased tooth. (2+4) (10 marks)', '(xi) Plaque control: Mechanical - tooth brushing twice daily with fluoride toothpaste using a correct technique (modified Bass), dental floss, interdental brushes and wood sticks, tongue cleaning, oral irrigators; professional removal (scaling, polishing) at regular recalls. Chemical - antiplaque mouthwashes: chlorhexidine (gold standard, short-term), essential oils, cetylpyridinium chloride, triclosan, stannous fluoride and other fluorides. Supportive - disclosing agents to show plaque, plaque indices, diet control (less frequent sugar), chewing sugar-free gum, health education and motivation.
(xii) Tooth 36 is the mandibular left first permanent molar; it erupts at about 6-7 years. Yes, it is an accessional tooth: it erupts distal to the primary dentition and has no primary predecessor (successional teeth replace primary teeth).
Treatment options for the carious 36 with a buccal sinus (chronic apical periodontitis/abscess with a sinus): (1) take a periapical radiograph and trace the sinus with gutta-percha; (2) root canal treatment, then a definitive restoration (crown or onlay to protect the root-filled molar) - the sinus heals once the canal is disinfected; (3) if the root canal treatment fails, non-surgical retreatment or periapical surgery (apicectomy); (4) root resection or hemisection if only one root is involved; (5) if the tooth cannot be restored, extraction followed by replacement with an implant, a fixed bridge or a removable partial denture. Antibiotics are not needed unless the infection is spreading or the patient is systemically unwell.', null, '[{"point": "(xi) Mechanical: tooth brushing, flossing, interdental brushes, tongue cleaning, professional prophylaxis/scaling; chemical: chlorhexidine, essential oils, triclosan, CPC, fluoride/ stannous fluoride; disclosing agents, diet (less sugar), regular recall, health education", "marks": 4}, {"point": "(xii) Tooth 36 (mandibular left first permanent molar) erupts at about 6-7 years; yes - it is an accessional tooth (erupts behind the primary teeth, no primary predecessor)", "marks": 2}, {"point": "(xii) Treatment options: root canal treatment then restoration/crown (sinus heals); retreatment or periapical surgery if it fails; root resection/ hemisection if one root is hopeless; extraction followed by replacement (implant, bridge, partial denture) if non-restorable; antibiotics only if spreading infection", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2015-case1', 6, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
You are doing your internship in a dental college when a 38-year-old male patient presents with a prominence of the left side of the lower jaw. Intra-oral examination revealed a large swelling of the mandible extending from about the canine to the molar region. The jaw was edentulous in that region. Digital pressure on the enlarged part of the mandible produced a crackling sound like that of crackling parchment. IOPA and occlusal radiographs revealed a large cyst causing buccal expansion and thinning of the cortical plate. Luckily for this patient, a spontaneous fracture of the jaw had not occurred.

(i) What are the cardinal signs of inflammation/swelling? (5)
(ii) From which branchial arch is the lower jaw derived? (1) (6 marks)', '(i) The five cardinal signs of inflammation are: rubor - redness (vasodilatation, increased blood flow); tumor - swelling (exudate from increased vascular permeability); calor - heat (increased blood flow); dolor - pain (chemical mediators such as bradykinin and prostaglandins, and tissue tension); and functio laesa - loss of function (added by Virchow).
(ii) The mandible develops from the first (mandibular) branchial (pharyngeal) arch, by intramembranous ossification lateral to Meckel''s cartilage.', null, '[{"point": "(i) Rubor (redness), tumor (swelling), calor (heat), dolor (pain), functio laesa (loss of function)", "marks": 5}, {"point": "(ii) First (mandibular) branchial arch", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2015-case2', 1, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
You are doing your internship in a dental college when a 38-year-old male patient presents with a prominence of the left side of the lower jaw. Intra-oral examination revealed a large swelling of the mandible extending from about the canine to the molar region. The jaw was edentulous in that region. Digital pressure on the enlarged part of the mandible produced a crackling sound like that of crackling parchment. IOPA and occlusal radiographs revealed a large cyst causing buccal expansion and thinning of the cortical plate. Luckily for this patient, a spontaneous fracture of the jaw had not occurred.

(iii) Define a cyst. What are dentigerous and non-dentigerous cysts? (1+6) (7 marks)', 'A cyst is a pathological cavity having fluid, semi-fluid or gaseous contents which are not created by the accumulation of pus; it is frequently, but not always, lined by epithelium (Kramer, 1974).
Dentigerous (follicular) cyst: a developmental odontogenic cyst that encloses the crown of an unerupted or impacted tooth and is attached to the tooth at the cemento-enamel junction; it arises from fluid accumulation between the reduced enamel epithelium and the enamel. It is commonest round mandibular third molars and maxillary canines, in the 2nd-4th decades; radiographically a well-defined unilocular radiolucency around the crown; it may become large, displace the tooth and expand the jaw; variants are central, lateral and circumferential.
Non-dentigerous cysts: all jaw cysts not related to the crown of an unerupted tooth - inflammatory radicular (periapical) and residual cysts (left after extraction), lateral periodontal cyst, odontogenic keratocyst (primordial cyst, in place of a missing tooth), gingival cysts, and non-odontogenic (fissural) cysts such as nasopalatine, median palatal, globulomaxillary and nasolabial cysts, plus pseudocysts (solitary bone cyst, aneurysmal bone cyst).', null, '[{"point": "Definition (Kramer): a pathological cavity with fluid, semi-fluid or gaseous contents, not created by the accumulation of pus, frequently but not always lined by epithelium", "marks": 1}, {"point": "Dentigerous (follicular) cyst: encloses the crown of an unerupted/impacted tooth, attached at the cemento-enamel junction; from the reduced enamel epithelium; mandibular third molars, maxillary canines; well-defined radiolucency round the crown", "marks": 3}, {"point": "Non-dentigerous cysts: cysts not associated with the crown of an unerupted tooth - radicular (periapical), residual, lateral periodontal, odontogenic keratocyst (primordial), and non-odontogenic/fissural cysts (nasopalatine etc.)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 7,
    756, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2015-case2', 2, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 4.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
You are doing your internship in a dental college when a 38-year-old male patient presents with a prominence of the left side of the lower jaw. Intra-oral examination revealed a large swelling of the mandible extending from about the canine to the molar region. The jaw was edentulous in that region. Digital pressure on the enlarged part of the mandible produced a crackling sound like that of crackling parchment. IOPA and occlusal radiographs revealed a large cyst causing buccal expansion and thinning of the cortical plate. Luckily for this patient, a spontaneous fracture of the jaw had not occurred.

(iv) Give the differential diagnosis of this cystic swelling. (5)
(v) What are the investigations for jaw cysts? (5) (10 marks)', '(iv) Differential diagnosis of a large expansile cystic lesion of the edentulous premolar-molar region of the mandible in a 38-year-old man: residual cyst (radicular cyst left after extraction); odontogenic keratocyst (commonest in the body/ramus, can be large, recurs); dentigerous cyst if a buried tooth is present; unicystic or multicystic ameloblastoma; central giant cell granuloma; solitary (traumatic) bone cyst and aneurysmal bone cyst; odontogenic myxoma; glandular odontogenic cyst; less likely a central malignancy or metastasis (ill-defined margins, pain, paraesthesia).
(v) Investigations: (1) history and examination - duration, pain, paraesthesia of the lip (mental nerve), eggshell crackling, fluctuation, vitality of adjacent teeth; (2) radiographs - IOPA and occlusal (buccal/lingual expansion), OPG for the whole lesion and other cysts, PA mandible; CT or CBCT to show size, cortical perforation, relation to the inferior alveolar canal; (3) aspiration with a wide-bore needle - straw-coloured fluid with cholesterol crystals (radicular/dentigerous), thick creamy keratin with low protein (< 4 g/100 ml) in a keratocyst, blood in vascular lesions, nothing in solid tumours; (4) biopsy (incisional for large lesions, excisional with enucleation for small ones) and histopathology - the definitive test; (5) blood tests (serum calcium, phosphate, alkaline phosphatase, PTH) if a brown tumour of hyperparathyroidism is possible; marsupialisation specimens also sent for histology.', null, '[{"point": "(iv) Residual cyst; odontogenic keratocyst; dentigerous cyst (buried tooth); ameloblastoma (unicystic/multicystic); central giant cell granuloma; solitary (traumatic) bone cyst/aneurysmal bone cyst; odontogenic myxoma; malignancy/ metastasis", "marks": 5}, {"point": "(v) History and clinical examination (eggshell crackling, fluctuation, tooth vitality, paraesthesia); radiographs - IOPA, occlusal, OPG, PA mandible; CT/CBCT for extent; aspiration (straw fluid, cholesterol crystals; keratin and protein < 4 g/dl in keratocyst; blood in vascular lesions); biopsy (incisional/ excisional) and histopathology; blood tests (calcium, PTH for brown tumour) where indicated", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2015-case2', 3, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
You are doing your internship in a dental college when a 38-year-old male patient presents with a prominence of the left side of the lower jaw. Intra-oral examination revealed a large swelling of the mandible extending from about the canine to the molar region. The jaw was edentulous in that region. Digital pressure on the enlarged part of the mandible produced a crackling sound like that of crackling parchment. IOPA and occlusal radiographs revealed a large cyst causing buccal expansion and thinning of the cortical plate. Luckily for this patient, a spontaneous fracture of the jaw had not occurred.

(vi) Name the cyst in this patient and justify your diagnosis. (1+5) (6 marks)', 'Provisional diagnosis: a residual cyst of the left body of the mandible (an inflammatory radicular cyst that persisted after the causative teeth were extracted).
Justification: the swelling lies in an edentulous region from the canine to the molar area, so teeth were lost there earlier; the patient is an adult (38 years) - residual cysts are found in adults; the swelling is slow-growing and painless, causing a prominence of the jaw; eggshell crackling on palpation shows a thinned, expanded buccal cortex over a fluid-filled cavity; IOPA and occlusal films show a large, well-defined (usually unilocular, corticated) radiolucency with buccal expansion; no unerupted tooth is described, which argues against a dentigerous cyst. An odontogenic keratocyst is the main alternative (it typically spreads along the bone with less expansion); the diagnosis is confirmed by aspiration and histopathology (stratified squamous epithelium with inflammatory cells in a residual cyst; thin parakeratinised corrugated lining with a palisaded basal layer in a keratocyst).', null, '[{"point": "Provisional diagnosis: residual cyst of the left mandible (accept odontogenic keratocyst with justification)", "marks": 1}, {"point": "Justification: edentulous region (teeth extracted earlier - a periapical cyst left behind), adult, slow painless expansion, eggshell crackling (thinned buccal cortex), well-defined unilocular radiolucency with buccal expansion, no unerupted tooth; confirmed by aspiration and histopathology", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2015-case2', 4, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
You are doing your internship in a dental college when a 38-year-old male patient presents with a prominence of the left side of the lower jaw. Intra-oral examination revealed a large swelling of the mandible extending from about the canine to the molar region. The jaw was edentulous in that region. Digital pressure on the enlarged part of the mandible produced a crackling sound like that of crackling parchment. IOPA and occlusal radiographs revealed a large cyst causing buccal expansion and thinning of the cortical plate. Luckily for this patient, a spontaneous fracture of the jaw had not occurred.

(vii) How would you manage this type of cyst surgically? (9)
(viii) What are the complications of jaw cysts? (2) (11 marks)', '(vii) Preparation: confirm the diagnosis (aspiration, biopsy), assess the extent and the inferior alveolar canal with OPG/CT, obtain consent; local anaesthesia with sedation for smaller cysts, general anaesthesia for a large one. Principles: remove the whole lining, preserve vital structures (inferior alveolar and mental nerves, adjacent teeth), avoid fracturing the thinned mandible.
Enucleation with primary closure (Partsch II) - the treatment of choice when feasible: raise a crestal/ envelope mucoperiosteal flap with releasing incisions placed over sound bone; remove the thin buccal bone to make a window; separate the cyst lining from the bone with curettes and shell it out in one piece; inspect and smooth the cavity, irrigate with saline, achieve haemostasis; close the flap with sutures over sound bone (a large cavity may be packed or grafted). Send the lining for histopathology.
Marsupialisation (Partsch I) or decompression - for very large cysts where enucleation risks fracture or nerve injury, or in poor-risk patients: open a window into the cyst, suture the lining to the oral mucosa, keep the cavity open with a pack, obturator or drainage tube; the cavity shrinks and bone fills in over months; a staged enucleation follows (Waldron). Disadvantage: the lining is not all examined and treatment is prolonged. For an odontogenic keratocyst: enucleation with peripheral ostectomy and/or Carnoy''s solution, long-term review because of recurrence.
Fracture prevention: soft diet, avoid trauma, intermaxillary fixation or a reconstruction plate/ bone graft if the cortex is very thin. Post-operative: antibiotics if needed, analgesics, mouthwash, suture removal at 7 days, radiographs at 6 and 12 months and yearly to see bone fill and any recurrence.
(viii) Complications of jaw cysts: pathological fracture of the weakened jaw; secondary infection (abscess, sinus); displacement, mobility or resorption of adjacent teeth; pressure on the inferior alveolar nerve (paraesthesia); recurrence after treatment (especially keratocyst); rarely ameloblastoma or squamous cell carcinoma arising from the lining; and, after surgery, oro-antral or oro-nasal communication in the maxilla.', null, '[{"point": "(vii) Pre-operative: diagnosis confirmed (aspiration/biopsy), imaging, consent, LA or GA; principles - complete removal, preserve vital structures (inferior alveolar nerve), prevent fracture", "marks": 2}, {"point": "(vii) Enucleation (Partsch II): mucoperiosteal flap, bony window, shell out the lining intact, smooth bone, irrigate, primary closure; for small and medium cysts; specimen to histopathology", "marks": 3}, {"point": "(vii) Marsupialisation (Partsch I)/ decompression: window, lining sutured to oral mucosa, pack/ obturator, cavity shrinks - for very large cysts near the nerve or with fracture risk; later enucleation (staged); keratocyst - enucleation with peripheral ostectomy/Carnoy''s", "marks": 3}, {"point": "(vii) Protection against fracture (soft diet, IMF or bone plate/graft if very thin), post-operative care and follow-up radiographs", "marks": 1}, {"point": "(viii) Pathological fracture, infection, recurrence, nerve damage/ paraesthesia, displacement or resorption of teeth, rarely ameloblastic or carcinomatous change", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 11,
    1188, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2015-case2', 5, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.5, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
You are doing your internship in a dental college when a 38-year-old male patient presents with a prominence of the left side of the lower jaw. Intra-oral examination revealed a large swelling of the mandible extending from about the canine to the molar region. The jaw was edentulous in that region. Digital pressure on the enlarged part of the mandible produced a crackling sound like that of crackling parchment. IOPA and occlusal radiographs revealed a large cyst causing buccal expansion and thinning of the cortical plate. Luckily for this patient, a spontaneous fracture of the jaw had not occurred.

(ix) Differentiate between an ameloblastoma and a cyst. (5) (5 marks)', 'Ameloblastoma vs jaw cyst: (1) Nature - ameloblastoma is a benign but locally aggressive odontogenic epithelial tumour (solid/multicystic, unicystic, peripheral); a cyst is a pathological cavity with fluid contents lined by epithelium. (2) Age and site - ameloblastoma mostly 3rd-5th decades, 80% in the mandibular molar-ramus region; cysts at all ages, site depends on type. (3) Clinical - ameloblastoma is a slow, painless, hard swelling that may become very large and perforate the cortex; a cyst gives smooth expansion, eggshell crackling and fluctuation. (4) Radiograph - ameloblastoma multilocular "soap-bubble" or "honeycomb" radiolucency with scalloped margins and knife-edge root resorption; a cyst is usually a unilocular, well-defined corticated radiolucency that displaces roots. (5) Aspiration - little or no fluid (solid) in ameloblastoma vs straw-coloured fluid with cholesterol crystals in a cyst. (6) Histology - follicular or plexiform islands of odontogenic epithelium with palisaded columnar cells showing reverse polarity and stellate reticulum-like centres vs a lining of stratified squamous epithelium with a fibrous wall. (7) Treatment and recurrence - ameloblastoma needs resection with a 1-1.5 cm margin of normal bone (high recurrence after curettage); cysts are enucleated or marsupialised with low recurrence (except keratocyst).', null, '[{"point": "Nature: ameloblastoma a benign but locally aggressive odontogenic tumour (solid/multicystic) vs cyst an epithelium-lined fluid cavity", "marks": 1}, {"point": "Radiograph: multilocular soap-bubble/honeycomb with scalloped margins, root resorption common vs unilocular well-defined corticated radiolucency, roots displaced rather than resorbed", "marks": 1.5}, {"point": "Behaviour: invasive, expands in all directions, perforates cortex, high recurrence vs slow expansion, low recurrence (except keratocyst)", "marks": 1}, {"point": "Aspiration and histology: no fluid or little fluid vs straw-coloured fluid with cholesterol crystals; follicular/plexiform islands with palisaded ameloblast-like cells vs cyst lining", "marks": 1}, {"point": "Treatment: resection with a margin of normal bone vs enucleation/ marsupialisation", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2015-case2', 6, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C2Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
You are doing your internship in a dental college when a 38-year-old male patient presents with a prominence of the left side of the lower jaw. Intra-oral examination revealed a large swelling of the mandible extending from about the canine to the molar region. The jaw was edentulous in that region. Digital pressure on the enlarged part of the mandible produced a crackling sound like that of crackling parchment. IOPA and occlusal radiographs revealed a large cyst causing buccal expansion and thinning of the cortical plate. Luckily for this patient, a spontaneous fracture of the jaw had not occurred.

(x) Draw the mandible and indicate the weak spots where a fracture is likely to take place. (5) (5 marks)', 'Draw a lateral view of the mandible showing the condyle, condylar neck, sigmoid notch, coronoid process, ramus, angle, body, alveolar process with teeth, mental foramen and symphysis. Mark the weak areas where fractures commonly occur: (1) the condylar neck - the commonest site, thin bone and indirect violence from a blow on the chin; (2) the angle - thin bone, change in direction, weakened further by an unerupted or impacted third molar; (3) the canine region/ parasymphysis - the long canine root and the mental foramen weaken the body; (4) the body at the mental foramen and wherever the bone is thinned by a cyst (as in this patient), atrophy of an edentulous jaw or a tumour; (5) the symphysis (less often). The coronoid process is rarely fractured, being protected by the zygomatic arch.', null, '[{"point": "Labelled drawing of the mandible (condyle, coronoid, ramus, angle, body, symphysis, mental foramen)", "marks": 2}, {"point": "Weak areas marked: condylar neck, angle (especially with an unerupted third molar), canine/mental foramen region (long canine root, foramen), body with a large cyst or atrophy, parasymphysis/symphysis", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "source": {"title": "BCSE 2015 Main Examination, Technical Paper III, Dental Surgery", "year": 2015, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-dental2015-case2', 7, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'C2Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2015 from me_q where key = 'C2Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The cavosurface angle of a cavity prepared for an amalgam restoration should be about', null, 'Amalgam has low edge strength, so a 90° cavosurface (butt) margin is used; composites may be bevelled.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '135°', false, 1), ('B', '90° (butt joint)', true, 2), ('C', '30°', false, 3), ('D', '45°', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Compared with steel burs, tungsten carbide burs', null, 'Carbide heads are hard and wear-resistant, suited to high-speed cutting, but are more brittle than steel.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'cannot be sterilised', false, 1), ('B', 'cut efficiently at high speed and stay sharp longer', true, 2), ('C', 'are designed for use at very low speed only', false, 3), ('D', 'are more flexible and less brittle', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a healthy adult, loss of up to 15% of the blood volume (class I haemorrhage) usually causes', null, 'Class I haemorrhage (≤ 15%, up to about 750 ml) is compensated: vital signs stay near normal.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'loss of consciousness', false, 1), ('B', 'a heart rate above 140 per minute', false, 2), ('C', 'marked hypotension', false, 3), ('D', 'little or no change in pulse rate and blood pressure', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Caseous necrosis is characteristic of', null, 'Cheese-like caseous necrosis within granulomas is typical of tuberculosis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'acute pancreatitis', false, 1), ('B', 'tuberculosis', true, 2), ('C', 'gas gangrene', false, 3), ('D', 'myocardial infarction', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In Guedel''s classification of the stages of general anaesthesia, the stage of surgical anaesthesia is', null, 'Stage I analgesia, stage II excitement, stage III surgical anaesthesia (planes 1-4), stage IV medullary paralysis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'stage I', false, 1), ('B', 'stage II', false, 2), ('C', 'stage III', true, 3), ('D', 'stage IV', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The standard oral regimen for antibiotic prophylaxis against infective endocarditis before a dental procedure, in an adult not allergic to penicillin, is', null, 'AHA: a single dose of amoxicillin 2 g orally 30-60 minutes before the procedure (only for high-risk cardiac conditions).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'dental-surgery'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Dental Surgery): BCSE 2015, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'dental-surgery'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'amoxicillin 2 g, 30-60 minutes before the procedure', true, 1), ('B', 'metronidazole 400 mg the night before', false, 2), ('C', 'amoxicillin 500 mg three times a day for 5 days after the procedure', false, 3), ('D', 'ampicillin 1 g intravenously after the procedure', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
commit;

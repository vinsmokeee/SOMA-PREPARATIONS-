-- ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'civil-engineering', 'Civil Engineering' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'civil-engineering') is null then raise exception 'unknown specialisation civil-engineering'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A doubly reinforced beam section becomes necessary under which of the following states:', null, 'Compression steel is added when the depth is restricted (moment exceeds the singly reinforced limit), when moments reverse (both faces in tension at times), and it also improves ductility and reduces long-term deflection.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'When depth is restricted', false, 1), ('B', 'All of the above', true, 2), ('C', 'When bending moment at a section can change in sign', false, 3), ('D', 'To improve the ductility of beam', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The principal tensile strength of concrete would be approximately ______ percent of its compressive strength:', null, 'The tensile strength of concrete is only about one tenth (roughly 10%) of its compressive strength, which is why steel carries the tension.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '15%', false, 1), ('B', '25%', false, 2), ('C', '10%', true, 3), ('D', '5%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If cracking is permitted for concrete in tension, the value of Poisson''s ratio of concrete will be:', null, 'Codes take Poisson''s ratio of concrete as about 0.2 for uncracked concrete and 0 when cracking in tension is permitted (e.g. EN 1992-1-1 cl. 3.1.3).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1', false, 1), ('B', '0', true, 2), ('C', '2', false, 3), ('D', '0.5', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Moment Redistribution procedure allows a designer to alter moments at particular sections to achieve the benefits of:', null, 'Redistribution evens out peak support and span moments, narrows the moment envelope and so reduces and simplifies reinforcement (less congestion at supports).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A more balanced moment distribution', false, 1), ('B', 'A reduction in the reinforcement requirements', false, 2), ('C', 'All of the above', true, 3), ('D', 'A reduction in the range of the moment envelope', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Preliminary estimate for a project is prepared:', null, 'A preliminary (rough/ approximate) estimate is prepared to obtain the administrative approval (sanction) of the competent authority; technical sanction needs the detailed estimate.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'For getting the administrative sanctions', true, 1), ('B', 'For preparing detailed estimates', false, 2), ('C', 'For getting the technical sanctions', false, 3), ('D', 'For the feasibility studies', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The moment of inertia of a semicircle of radius r about its centroidal axis XX (parallel to the diameter) is given by:', null, 'About its own centroidal axis parallel to the diameter, I = (pi/8 - 8/(9 pi)) r^4 = 0.11 r^4 (about the diameter it is pi r^4/8 = 0.393 r^4).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '0.14 r^4', false, 1), ('B', '0.2 r^4', false, 2), ('C', '0.22 r^4', false, 3), ('D', '0.11 r^4', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Columns which have length less than 8 times their diameter or slenderness ratio less than 32 are called:', null, 'Columns with length under about 8 times the diameter (slenderness ratio under about 32) fail by crushing, not buckling, and are called short columns.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Short columns', true, 1), ('B', 'Intermediate columns', false, 2), ('C', 'Slender columns', false, 3), ('D', 'Long columns', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the most important design parameter used in designing a continuous flow rectangular sedimentation tank for removal of discrete particles?', null, 'For discrete settling, removal efficiency depends on the surface overflow rate (flow / surface area) compared with the settling velocity, not on depth.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Depth of the tank', false, 1), ('B', 'Temperature of the water to be treated', false, 2), ('C', 'Length of the tank', false, 3), ('D', 'Surface overflow rate', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following parameters is not included in the routine characterization of solid waste for its physical composition?', null, 'Energy (calorific) value is a chemical/ fuel property found by calorimetry; moisture content, density and particle size describe the physical composition.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Density', false, 1), ('B', 'Energy value', true, 2), ('C', 'Moisture content', false, 3), ('D', 'Particle size analysis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Choose the statically indeterminate beams from the following:', null, 'Fixed and continuous beams have more unknown reactions than the equations of static equilibrium, so both are statically indeterminate.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Continuous beams', false, 1), ('B', 'Both above', true, 2), ('C', 'Fixed beams', false, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What are the air pollutants responsible for acid rain within and downwind areas of major industrial emissions?', null, 'SO2 and NOx from burning fuels form sulphuric and nitric acids in the atmosphere, which fall as acid rain.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Methane and hydrogen sulfide', false, 1), ('B', 'Hydrogen sulfide and oxides of nitrogen', false, 2), ('C', 'Sulfur dioxide and oxides of nitrogen', true, 3), ('D', 'Carbon dioxide and hydrogen sulfide', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following conditions is valid in case of unconfined compression test in comparison to triaxial test?', null, 'The unconfined compression test is a triaxial test with zero cell (confining) pressure, so the minor principal stress is 0.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Minor principal stress = 0', true, 1), ('B', 'Major principal stress = 3 x minor principal stress', false, 2), ('C', 'Minor principal stress = major principal stress', false, 3), ('D', 'Minor principal stress = 0.5 x major principal stress', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A rectangular beam of length L supported at its two ends carries a central concentrated load W at its centre. The maximum deflection occurs', null, 'For a simply supported beam with a central point load, the deflection is symmetric and maximum at mid span (WL^3/48EI).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'At the mid span', true, 1), ('B', 'At the ends', false, 2), ('C', 'At 1/4 from both ends', false, 3), ('D', 'At 1/3 from both ends', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The typical flexible pavement failures are', null, 'Flexible pavements fail by alligator (fatigue) and longitudinal cracking, consolidation/ rutting of layers and waves and corrugations, among others.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Alligator and longitudinal cracking', false, 1), ('B', 'Consolidation of pavement layers', false, 2), ('C', 'All of the above', true, 3), ('D', 'Formation of waves and corrugations', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The compressive strength of 100 mm cube as compared to 150 mm cube is always', null, 'Smaller specimens give higher strength (size effect: fewer flaws and greater end restraint), so a 100 mm cube shows more strength than a 150 mm cube.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Less', false, 1), ('B', 'Equal', false, 2), ('C', 'May be any of the above', false, 3), ('D', 'More', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When the fluid properties do not change with time, it is a _____ flow', null, 'In steady flow the fluid properties (velocity, pressure, density) at a point do not change with time; uniform flow means no change with distance.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Uniform', false, 1), ('B', 'Unsteady', false, 2), ('C', 'Non-uniform', false, 3), ('D', 'Steady', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A centrifugal pump converts _____ energy into hydraulic energy', null, 'A centrifugal pump receives mechanical (shaft) energy from the motor and converts it into hydraulic (pressure and kinetic) energy of the liquid.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Mechanical', true, 1), ('B', 'Pressure', false, 2), ('C', 'Kinetic', false, 3), ('D', 'Electrical', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Generally for RCC works the concrete used is of the grade', null, 'IS 456:2000 sets M20 as the minimum grade for reinforced concrete, and it is the grade most commonly used for ordinary RCC work.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'M25', false, 1), ('B', 'M30', false, 2), ('C', 'M10', false, 3), ('D', 'M20', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In the design of a simply supported skew bridge (skew slab):

a) In which direction should the main reinforcement be provided? (3 marks)', 'a) In a skew slab the load does not span along the roadway centre line but tends to take the shortest path between the supports, concentrating at the obtuse corners. For a small skew angle (up to about 15-20 degrees) the main reinforcement can be placed parallel to the direction of traffic (the free edges), designed on the skew span. For larger skews the main reinforcement is placed perpendicular to the supports (abutments) in the central portion of the slab, while in the edge strips the bars run parallel to the free edges; the reinforcement found for the right span is increased for the skew (for example multiplied by the secant of the skew angle).', null, '[{"point": "Load in a skew slab takes the shortest path between the supports (towards the obtuse corners). For small skew (up to about 15-20 degrees) the main bars may be placed parallel to the traffic/ free edges (along the skew span); for larger skew the main bars are placed perpendicular to the supports (abutments) in the central zone, with bars parallel to the free edges in the edge strips; the main steel is designed for the skew effect (e.g. increased by sec of the skew angle)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["The skew angle limit for changing the direction of main steel (15-20 degrees given) differs between codes and textbooks; an engineer should confirm the IRC rule."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2011-s1', 1, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'In the design of a simply supported skew bridge (skew slab):

b) How should the distribution reinforcement and the obtuse corners be reinforced? (2 marks)', 'b) The distribution reinforcement is placed parallel to the supports. Extra reinforcement is provided at the obtuse corners, at both top and bottom, to resist the high hogging moments, torsion and concentrated reactions there, and the free edges are strengthened with edge beams or extra bars.', null, '[{"point": "Distribution bars parallel to the supports (abutments); extra top and bottom reinforcement at the obtuse corners to resist the high negative (hogging) moments, torsion and reactions there; edge strips/ edge beams strengthened", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["The skew angle limit for changing the direction of main steel (15-20 degrees given) differs between codes and textbooks; an engineer should confirm the IRC rule."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2011-s1', 2, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'For designing concrete structures, normally maximum aggregate sizes ranging from 10 mm to 20 mm are adopted.

a) What are the effects of increasing the maximum size of aggregate on the concrete? (3 marks)', 'a) Increasing the maximum aggregate size reduces the total surface area to be coated with paste, so less water and cement are needed for the same workability. This lowers the water-cement ratio, drying shrinkage, heat of hydration and cost. However, larger particles have a weaker bond with the paste (weaker transition zone), water collects under them (internal bleeding), and in rich, high-strength mixes strength falls when the size goes beyond about 40 mm; large aggregate is also hard to place between bars.', null, '[{"point": "Larger aggregate: less surface area, so less water and cement for the same workability - lower w/c, less shrinkage, less heat of hydration and cost; but weaker bond/ interfacial transition zone, more internal bleeding under large particles, lower strength in rich mixes above about 40 mm, harder placing between bars", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2011-s2', 1, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'For designing concrete structures, normally maximum aggregate sizes ranging from 10 mm to 20 mm are adopted.

b) Does an increase of the maximum aggregate size benefit the structures? Justify your answer. (2 marks)', 'b) An increase benefits a structure only up to a limit. It is useful in mass concrete such as dams, thick foundations and retaining walls (40 mm or larger). In reinforced members the size is limited by the member thickness and the spacing of bars and cover (IS 456: not more than one quarter of the minimum thickness and 5 mm less than the minimum clear spacing between bars or the cover), so 20 mm (10 mm for thin sections) is adopted. Using larger aggregate there would cause honeycombing and poor bond, so it does not benefit the structure.', null, '[{"point": "Only up to a limit: beneficial for mass concrete (dams, foundations - 40-150 mm), but in RCC the size is limited by member thickness and bar spacing/ cover (IS 456: not more than 1/4 of minimum thickness, 5 mm less than clear spacing or cover), so 20 mm is usual for reinforced members; no general benefit", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2011-s2', 2, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Are there any differences in the methods of compaction between clayey soil material and sandy material?

a) Explain how clayey (cohesive) soil is compacted. (2 marks)', 'a) Clayey (cohesive) soils have cohesion between fine particles, so they are compacted by pressure and kneading that squeezes out air: sheepsfoot (tamping-foot) rollers and pneumatic-tyred rollers, in fairly thin layers (about 150-200 mm). Moisture is critical: the soil must be compacted close to its optimum moisture content found from the Proctor test.', null, '[{"point": "Clayey soil: compacted by kneading/ pressure - sheepsfoot (tamping) and pneumatic-tyred rollers; at or near optimum moisture content, which is critical; thin layers; static weight more effective than vibration", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2011-s3', 1, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Are there any differences in the methods of compaction between clayey soil material and sandy material?

b) Explain how sandy (cohesionless) soil is compacted and how it differs from clayey soil. (3 marks)', 'b) Sandy (cohesionless) soils have no cohesion, so vibration is most effective: it makes the grains rearrange into a dense packing. Vibratory smooth-wheel rollers, vibrating plates and, for deep deposits, vibroflotation are used, and thicker layers are possible. Sand is much less sensitive to water content (it can be compacted dry or saturated, e.g. by flooding), and its compaction is controlled by relative density. Sheepsfoot rollers are ineffective on sand, and vibration alone is less effective on clay.', null, '[{"point": "Sandy soil: compacted by vibration - vibratory rollers, vibrating plates, vibroflotation; smooth-wheel vibratory rollers; less sensitive to moisture (can be flooded/ saturated or dry); thicker layers possible; control by relative density rather than Proctor density; difference stated", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2011-s3', 2, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the design of concrete structures.

a) What is the working stress approach? (2 marks)', 'a) The working stress method is based on elastic theory. Members are analysed under the actual service (working) loads and designed so that the stresses in concrete and steel do not exceed permissible stresses, obtained by dividing the material strengths by a factor of safety. It assumes a linear stress-strain relation and uses the modular ratio; a single factor of safety is applied to the materials.', null, '[{"point": "Working stress method: elastic theory under service (working) loads; stresses in concrete and steel kept below permissible stresses = strength / factor of safety; modular ratio; one factor of safety on the material; straight-line stress distribution", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2011-s4', 1, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S4a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on the design of concrete structures.

b) What is the limit state approach, and how does it differ from the working stress approach? (3 marks)', 'b) The limit state method designs the structure so that it does not reach any limit state - the limit state of collapse (flexure, shear, compression, torsion) for safety and the limit states of serviceability (deflection, cracking) for use. It uses characteristic strengths and loads with partial safety factors on loads (for example 1.5 for dead plus live load) and on materials (1.5 for concrete, 1.15 for steel), and the actual non-linear behaviour of materials near failure.
Differences: WSM uses service loads and permissible stresses with one factor of safety and elastic behaviour; LSM uses factored loads, design strengths and partial safety factors, considers ultimate behaviour, checks serviceability separately and usually gives more economical and realistic designs. IS 456:2000 recommends the limit state method.', null, '[{"point": "Limit state method: design for safety (limit state of collapse - flexure, shear, compression, torsion) and serviceability (deflection, cracking); partial safety factors on loads (e.g. 1.5) and materials (1.5 concrete, 1.15 steel); characteristic values; uses ultimate (non-linear) behaviour; more economical and rational; differences stated (loads/ factors, stress-strain, serviceability checks, economy)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 3,
    324, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2011-s4', 2, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 5 storey shopping complex project is under construction in Thimphu and the Contractor is all set to carry out the third floor slab casting. The Engineer does his final checks including the on site slump test of the concrete mix. The slump test passed and the Engineer orders the Contractor to go ahead with the slab casting. Also, the Engineer decides to send some cube samples for compression test to a recognized laboratory. After 7 days, the compression test results arrive and the concrete has failed.

Part A Q1. What is the basic difference between the slump test and the compression test, and what are they used for? Why can a compression test not be done at site before any concreting works? (4 marks)', 'The slump test is done on fresh concrete at site, immediately before placing; it measures the consistency (workability) of the mix and shows whether the water content and batching are uniform. The compression test is done on hardened concrete cubes (usually 150 mm) cast from the same concrete and cured, normally tested at 7 and 28 days in a compression testing machine; it measures the compressive strength and is used to accept the concrete against its specified grade (e.g. M20).
A compression test cannot be done before concreting because strength develops only as the cement hydrates over days and weeks of curing. The cubes must be cured (in water, about 27 degrees C) for 7 or 28 days and tested in a laboratory machine, so the result can only come after the concrete has been placed. Strength at site is therefore assured beforehand by mix design, trial mixes and control of materials.', null, '[{"point": "Slump test: on fresh concrete at site, measures consistency/ workability (and checks uniformity of batches, e.g. water added); compression test: on hardened cube specimens (150 mm) after curing (7 and 28 days), measures compressive strength for acceptance against the grade", "marks": 2}, {"point": "Compression test cannot be done before concreting because concrete gains strength only with time through hydration and curing - specimens need 7/ 28 days of curing in water and a testing machine in a laboratory; results come only after casting", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Remedial steps for failed cubes are general practice (IS 456:2000 cl. 17 acceptance criteria, NDT, cores, load test); an engineer should check. Part B Q1: the joist spacing is not given in the paper, so the moment is answered in terms of the spacing and as the joist''s moment of resistance."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2011-case1', 1, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 5 storey shopping complex project is under construction in Thimphu and the Contractor is all set to carry out the third floor slab casting. The Engineer does his final checks including the on site slump test of the concrete mix. The slump test passed and the Engineer orders the Contractor to go ahead with the slab casting. Also, the Engineer decides to send some cube samples for compression test to a recognized laboratory. After 7 days, the compression test results arrive and the concrete has failed.

Part A Q2. If you were the Engineer in the above case, what would you have done if the slump test had failed in the first place? (4 marks)', 'I would not allow that concrete to be placed. I would reject the batch (or, if the slump is only slightly low and the mix allows, let it be adjusted only with an approved plasticiser - never by adding extra water at site, which would lower the strength). I would then find the cause - wrong water content, moisture in the sand not corrected, poor grading, wrong proportions, insufficient mixing, delay in transport or a missing admixture - and have the contractor correct the batching according to the approved mix design. A fresh batch would be tested, and casting would go ahead only after the slump test passed. I would record the event in the site order book and quality records.', null, '[{"point": "Reject/ not allow that batch to be placed; do not add water at site to increase slump", "marks": 1}, {"point": "Find the cause (wrong water content, aggregate moisture, grading, mixing time, delay/ transport, admixture) and correct the mix as per the approved mix design, adjust batching (e.g. water correction for wet sand), repeat the test", "marks": 2}, {"point": "Allow casting only after a passing slump test; record and inform; if slump is low use approved plasticiser rather than water", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Remedial steps for failed cubes are general practice (IS 456:2000 cl. 17 acceptance criteria, NDT, cores, load test); an engineer should check. Part B Q1: the joist spacing is not given in the paper, so the moment is answered in terms of the spacing and as the joist''s moment of resistance."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2011-case1', 2, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 5 storey shopping complex project is under construction in Thimphu and the Contractor is all set to carry out the third floor slab casting. The Engineer does his final checks including the on site slump test of the concrete mix. The slump test passed and the Engineer orders the Contractor to go ahead with the slab casting. Also, the Engineer decides to send some cube samples for compression test to a recognized laboratory. After 7 days, the compression test results arrive and the concrete has failed.

Part A Q3. Since the compression test failed and the concrete slab has already been cast, what do you suggest technically? (6 marks)', '1. Check the result first: at 7 days concrete normally reaches only about 65-70% of its 28-day strength, so compare the 7-day value with the expected 7-day value. Check whether the sampling, making, curing and testing of the cubes were correct, because a poor cube does not always mean poor concrete.
2. Keep the props in place, stop loading that slab and wait for the 28-day cube results, then judge them against the acceptance criteria of IS 456 (mean of groups and individual results).
3. If the 28-day results still fail, test the structure itself: non-destructive tests (rebound hammer, ultrasonic pulse velocity) to map weak areas, then core tests - the concrete is acceptable if the core strength is at least 85% of the cube strength required. If doubt remains, carry out a load test on the slab (deflection and recovery criteria).
4. Decide on action: if the strength is adequate, accept it; if moderately deficient, strengthen it (additional beams or supports, steel plate or fibre-reinforced polymer bonding, reduced design load); if seriously deficient, remove and recast the defective portion. Find and correct the cause for future pours.', null, '[{"point": "Do not panic: 7-day strength is only about 65-70% of the 28-day strength; check whether the 7-day result is consistent with the target; check the test (sampling, curing, testing errors); wait for 28-day cube results and apply IS 456 acceptance criteria", "marks": 2}, {"point": "If doubtful: non-destructive tests (rebound hammer, ultrasonic pulse velocity), core tests (IS 456 cl. 17.4: core strength at least 85% of cube strength), load test of the slab if needed (deflection and recovery criteria)", "marks": 2}, {"point": "Depending on results: accept, strengthen (additional beams/ jacketing, steel plates, FRP, reduce loading) or remove and recast the defective portion; stop further work on that floor (props kept) until decided; record cause", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Remedial steps for failed cubes are general practice (IS 456:2000 cl. 17 acceptance criteria, NDT, cores, load test); an engineer should check. Part B Q1: the joist spacing is not given in the paper, so the moment is answered in terms of the spacing and as the joist''s moment of resistance."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2011-case1', 3, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 5 storey shopping complex project is under construction in Thimphu and the Contractor is all set to carry out the third floor slab casting. The Engineer does his final checks including the on site slump test of the concrete mix. The slump test passed and the Engineer orders the Contractor to go ahead with the slab casting. Also, the Engineer decides to send some cube samples for compression test to a recognized laboratory. After 7 days, the compression test results arrive and the concrete has failed.

Part A Q4. Propose your own quality assurance plan to be implemented so that such complications can be avoided in project execution. (6 marks)', 'Quality assurance plan:
1. Planning: an inspection and test plan stating what is tested, how often, by whom and the acceptance criteria; qualified engineers and supervisors with clear responsibilities.
2. Materials: approved sources; test cement, sand, aggregates (grading, silt, moisture), water and steel before use; store cement and steel properly.
3. Mix design: a design mix for the grade with trial mixes and cubes before the project starts; weigh batching with calibrated equipment and a mixer of adequate size; moisture correction of aggregates each day.
4. Before each pour: checklist (''pour card'') for formwork, levels, reinforcement, cover blocks and embedded items signed by the engineer.
5. During concreting: slump test on batches, cube samples at the IS 456 frequency, controlled placing within the time limit, proper vibration, no water added at site.
6. Curing: continuous curing for at least 7-10 days (more with blended cements); protection in cold Thimphu weather.
7. Records and correction: test registers, cube results from an accredited laboratory, non-conformance reports with corrective actions, regular audits and training of workers.', null, '[{"point": "Before work: approved mix design and trial mixes, tested materials (cement, sand, aggregate, water, steel), qualified staff, method statements, inspection and test plan, calibrated batching (weigh batching)", "marks": 2}, {"point": "During work: checks of formwork and reinforcement before pour (checklist/ pour card), batching control and moisture correction, slump at each batch, cube sampling as per IS 456 frequency, proper placing, vibration, curing for at least 7-10 days", "marks": 2}, {"point": "After/ system: records, testing in an accredited lab, NCR and corrective actions, audits, training, supervision, responsibility matrix; third-party checks", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 6,
    648, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Remedial steps for failed cubes are general practice (IS 456:2000 cl. 17 acceptance criteria, NDT, cores, load test); an engineer should check. Part B Q1: the joist spacing is not given in the paper, so the moment is answered in terms of the spacing and as the joist''s moment of resistance."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2011-case1', 4, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.5, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 5 storey shopping complex project is under construction in Thimphu and the Contractor is all set to carry out the third floor slab casting. The Engineer does his final checks including the on site slump test of the concrete mix. The slump test passed and the Engineer orders the Contractor to go ahead with the slab casting. Also, the Engineer decides to send some cube samples for compression test to a recognized laboratory. After 7 days, the compression test results arrive and the concrete has failed.

Part A Q5. Construct a network diagram for the above project comprising the activities A, B, C, D, E, F and G with the following relationships. Number the events and indicate the activity durations in your network. Identify the critical path and name the critical activities.
Relationships: A is the initial activity of the project (A precedes activities B, C and D); B precedes E; C precedes F; D precedes G; E precedes F; F precedes G; G is the terminal activity of the project.
Durations (days): A = 3, B = 6, C = 16, D = 10, E = 8, F = 5, G = 3. (10 marks)', 'Network (events in brackets): A (1-2) 3 days; B (2-3) 6; C (2-4) 16; D (2-5) 10; E (3-4) 8; F (4-5) 5; G (5-6) 3. F starts at event 4 after both C and E; G starts at event 5 after both D and F, so no dummy is needed.
Earliest event times: E1 = 0; E2 = 3; E3 = 3 + 6 = 9; E4 = max(3 + 16, 9 + 8) = 19; E5 = max(3 + 10, 19 + 5) = 24; E6 = 24 + 3 = 27.
Paths: A-B-E-F-G = 3 + 6 + 8 + 5 + 3 = 25 days; A-C-F-G = 3 + 16 + 5 + 3 = 27 days; A-D-G = 3 + 10 + 3 = 16 days.
Critical path: A-C-F-G (1-2-4-5-6), project duration 27 days. Critical activities: A, C, F and G (zero float). B and E have a total float of 2 days and D has 11 days.', null, '[{"point": "Correct network: events numbered, e.g. A 1-2, B 2-3, C 2-4, D 2-5, E 3-4, F 4-5, G 5-6, with durations shown (no dummy needed)", "marks": 4}, {"point": "Path durations: A-B-E-F-G = 25 days; A-C-F-G = 27 days; A-D-G = 16 days (or event times: E1=0, E2=3, E3=9, E4=19, E5=24, E6=27)", "marks": 3}, {"point": "Critical path A-C-F-G, project duration 27 days; critical activities A, C, F, G (zero total float); floats of others (B and E 2 days, D 11 days)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Remedial steps for failed cubes are general practice (IS 456:2000 cl. 17 acceptance criteria, NDT, cores, load test); an engineer should check. Part B Q1: the joist spacing is not given in the paper, so the moment is answered in terms of the spacing and as the joist''s moment of resistance."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2011-case1', 5, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 5 storey shopping complex project is under construction in Thimphu and the Contractor is all set to carry out the third floor slab casting. The Engineer does his final checks including the on site slump test of the concrete mix. The slump test passed and the Engineer orders the Contractor to go ahead with the slab casting. Also, the Engineer decides to send some cube samples for compression test to a recognized laboratory. After 7 days, the compression test results arrive and the concrete has failed.

Part B Q1. In the above shopping complex project, a floor has to carry a load of 12 kN per square metre. The floor is supported on rectangular joists, each 300 mm deep x 100 mm wide and 5 m long (simply supported). Calculate the maximum bending moment to which each joist is subjected. (8 marks)', 'Each joist carries the floor load from a strip of width equal to the joist spacing s (metres).
Load per metre on one joist: w = 12 kN/m2 x s = 12 s kN/m.
The joist is simply supported over L = 5 m, so the maximum bending moment occurs at mid span:
M max = w L^2 / 8 = 12 s x 5^2 / 8 = 37.5 s kNm.
(With the joists placed at the spacing found in Q2, s = 0.32 m, M max = 37.5 x 0.32 = 12 kNm, which equals the moment of resistance of each joist.)', null, '[{"point": "Load on one joist = 12 x s kN/m, where s = centre-to-centre spacing (m); simply supported span 5 m", "marks": 3}, {"point": "M max = wL^2/8 = 12 s x 5^2/8 = 37.5 s kNm at mid span", "marks": 3}, {"point": "With the permissible stress of Q2 this equals the moment of resistance 12 kNm (at s = 0.32 m)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Remedial steps for failed cubes are general practice (IS 456:2000 cl. 17 acceptance criteria, NDT, cores, load test); an engineer should check. Part B Q1: the joist spacing is not given in the paper, so the moment is answered in terms of the spacing and as the joist''s moment of resistance."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2011-case1', 6, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C1Q6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q6' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q6';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 5 storey shopping complex project is under construction in Thimphu and the Contractor is all set to carry out the third floor slab casting. The Engineer does his final checks including the on site slump test of the concrete mix. The slump test passed and the Engineer orders the Contractor to go ahead with the slab casting. Also, the Engineer decides to send some cube samples for compression test to a recognized laboratory. After 7 days, the compression test results arrive and the concrete has failed.

Part B Q2. In the above shopping complex project, a floor has to carry a load of 12 kN per square metre. The floor is supported on rectangular joists, each 300 mm deep x 100 mm wide and 5 m long (simply supported). Calculate the distance apart (centre to centre) at which the joists should be placed so that the maximum stress in the joists does not exceed 8 x 10^6 N/m^2. (8 marks)', 'Section modulus of the joist (b = 0.1 m, d = 0.3 m): Z = b d^2 / 6 = 0.1 x 0.3^2 / 6 = 1.5 x 10^-3 m^3.
Moment of resistance at the permissible stress: M = f x Z = 8 x 10^6 N/m^2 x 1.5 x 10^-3 m^3 = 12,000 Nm = 12 kNm.
Maximum bending moment from Q1: M = 37.5 s kNm.
Equating: 37.5 s = 12, so s = 0.32 m.
The joists should be placed 320 mm apart, centre to centre (or closer).', null, '[{"point": "Section modulus Z = bd^2/6 = 0.1 x 0.3^2/6 = 1.5 x 10^-3 m^3", "marks": 3}, {"point": "Moment of resistance M = f Z = 8 x 10^6 x 1.5 x 10^-3 = 12,000 Nm = 12 kNm", "marks": 2}, {"point": "37.5 s = 12, so s = 0.32 m = 320 mm centre to centre", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 8,
    864, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Remedial steps for failed cubes are general practice (IS 456:2000 cl. 17 acceptance criteria, NDT, cores, load test); an engineer should check. Part B Q1: the joist spacing is not given in the paper, so the moment is answered in terms of the spacing and as the joist''s moment of resistance."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2011-case1', 7, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C1Q7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q7' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 5.0, 1 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.0, 2 from me_q where key = 'C1Q7';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
A 5 storey shopping complex project is under construction in Thimphu and the Contractor is all set to carry out the third floor slab casting. The Engineer does his final checks including the on site slump test of the concrete mix. The slump test passed and the Engineer orders the Contractor to go ahead with the slab casting. Also, the Engineer decides to send some cube samples for compression test to a recognized laboratory. After 7 days, the compression test results arrive and the concrete has failed.

Part B Q3. Which reinforcement type, Fe 415 or Fe 500, would you prefer to use in the design of the above shopping complex? Give at least four reasons for your choice. (4 marks)', 'Either choice earns marks with good reasons. A typical answer:
I would prefer Fe 500 (ductile grade Fe 500D) because:
1. Its higher yield strength (500 MPa against 415 MPa) needs about 15-17% less steel area, saving cost and weight.
2. Fewer or smaller bars reduce congestion at beam-column joints, making placing and compaction of concrete easier in a large commercial building.
3. Less steel means less handling, cutting and bending, and faster construction.
4. The D grade has better elongation and ductility, which is needed because Bhutan is in a high seismic zone.
(If Fe 415 is chosen: higher ductility and elongation for earthquake resistance, easier bending and detailing, lower working stresses that help control cracking and deflection, and wide availability and familiarity at site.)', null, '[{"point": "A clear choice with at least four valid reasons, 1 each. Fe 500: higher yield strength - less steel, less congestion, lower cost and weight, easier placing; Fe 500D gives adequate ductility for seismic zones. Fe 415: more ductile (higher elongation) - better for earthquake-prone Bhutan, easier bending, better crack/ deflection control at lower working stresses, widely available and familiar to workers", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Remedial steps for failed cubes are general practice (IS 456:2000 cl. 17 acceptance criteria, NDT, cores, load test); an engineer should check. Part B Q1: the joist spacing is not given in the paper, so the moment is answered in terms of the spacing and as the joist''s moment of resistance."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2011-case1', 8, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C1Q8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q8' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q8';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'C1Q8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
The Royal Government of Bhutan proposes to construct a road link between Shingkhar (Bumthang) and Gorgan (Lhuntse). The bypass is expected to save travel time and distance and to reduce various risks by avoiding the Thrumshing La pass. Assume you have been assigned the job of route survey.

Part A Q1. Explain the various stages of route survey that you would undertake, and explain each stage. (20 marks)', '1. Map study: study topographic maps and satellite images of the area between Shingkhar and Gorgan; mark the obligatory points (end points, suitable saddles or passes, bridge sites) and possible routes with acceptable gradients (using contours), avoiding steep cliffs, unstable slopes, swamps and protected or religious sites. Several alternatives are drawn.
2. Reconnaissance survey: a team walks along the alternative routes with simple instruments (abney level or clinometer, altimeter, GPS, compass) to collect information on gradients and length, geology and landslide areas, streams and drainage, river crossings, forest and protected areas (Thrumshingla National Park), settlements and land use, availability of construction materials and labour, and climate (snow, rain). Two or three feasible routes are recommended.
3. Preliminary survey: a detailed traverse of the selected routes with total station or GPS, levelling, cross-sections, soil and geological investigation, hydrological data for bridges and culverts, and rough quantity and cost estimates. The alternatives are compared on length, gradient, construction and maintenance cost, environmental impact and road user benefits, and the best alignment is chosen (aerial, satellite or LiDAR surveys can speed this stage).
4. Final location and detailed survey: the centre line of the chosen alignment is fixed and pegged on the ground, curves are set out, bench marks are established, longitudinal sections and cross-sections are taken at close intervals, detailed soil and material investigations are done and data for drainage structures and retaining walls are collected. These give the detailed design drawings, quantities and estimates (detailed project report).', null, '[{"point": "Map study: topographic maps (contours) to mark possible routes, obligatory points (Shingkhar, Gorgan, saddles, river crossings), avoid unstable areas; alternatives", "marks": 4}, {"point": "Reconnaissance survey: walk-over of alternatives with simple instruments (abney level, clinometer, GPS, altimeter) - gradients, geology, landslides, drainage, river crossings, forests/ protected areas, settlements, materials, labour; report and choice of 2-3 routes", "marks": 5}, {"point": "Preliminary survey: traverse along alternatives with total station/ GPS, levels, cross-sections, soil and geology, hydrology, traffic and cost estimates; comparison and selection of the best alignment (now often by aerial/ satellite/ LiDAR survey)", "marks": 6}, {"point": "Final location and detailed survey: pegging the centre line on the ground, curves set out, longitudinal and cross sections at close intervals, bench marks, soil investigation, drainage structures, data for detailed design, drawings and estimates (DPR)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Hill-road alignment and survey stages follow standard highway textbooks (map study, reconnaissance, preliminary survey, final location and detailed survey) and IRC hill-road practice."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2011-case2', 1, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
The Royal Government of Bhutan proposes to construct a road link between Shingkhar (Bumthang) and Gorgan (Lhuntse). The bypass is expected to save travel time and distance and to reduce various risks by avoiding the Thrumshing La pass. Assume you have been assigned the job of route survey.

Part A Q2. What are the controlling factors determining the selection of the road alignment? (15 marks)', 'Controlling factors:
1. Obligatory points: points the road must pass (the two ends, suitable saddles, good bridge sites, villages to be served) and points it must avoid (unstable slopes, cliffs, religious sites, protected core zones, marshes).
2. Traffic: the alignment should suit the expected traffic and the purpose of the link, connecting the places that generate traffic.
3. Geometric design: gradients within the ruling and limiting values, minimum radii of curves and hairpin bends, adequate sight distance and widths; in hills, the ineffective rise and fall should be minimum (resisting length).
4. Stability and geology: in Bhutan''s mountains the alignment should run on stable slopes and good rock, avoid landslide and debris-flow areas and fragile geology, and limit deep cuts.
5. Drainage and hydrology: fewest possible cross-drainage structures, good drainage of the road, safe crossing of rivers and streams at narrow, stable points.
6. Economy: low construction, maintenance and vehicle operating costs; shortest practical length.
7. Environment and society: least damage to forests and wildlife (national parks and corridors), minimum land acquisition and resettlement, respect for cultural sites.
8. Climate: avoid areas of heavy snow and ice (e.g. north-facing slopes at high altitude), fog and frequent slides; availability of construction materials and labour.', null, '[{"point": "Obligatory points (to pass through/ avoid), traffic and the purpose of the link, shortest and easiest route", "marks": 4}, {"point": "Geometric design: ruling and limiting gradients, curves and hairpin bends, sight distance; hill-road factors - stability of slopes, landslides, geology, resisting length, number of cross-drainage structures", "marks": 5}, {"point": "Economy (construction, maintenance, vehicle operation costs), drainage and hydrology, environmental and social factors (forests, protected areas, land acquisition, settlements, religious sites), snow/ climate, availability of materials", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Hill-road alignment and survey stages follow standard highway textbooks (map study, reconnaissance, preliminary survey, final location and detailed survey) and IRC hill-road practice."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2011-case2', 2, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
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
The Royal Government of Bhutan proposes to construct a road link between Shingkhar (Bumthang) and Gorgan (Lhuntse). The bypass is expected to save travel time and distance and to reduce various risks by avoiding the Thrumshing La pass. Assume you have been assigned the job of route survey.

Part B Q2. The Department of Roads proposes to widen an existing single lane road of length 40 km between Sarpang and Gelephu to double lane. For mechanised construction of this work, what plants and equipment do you feel are necessary? (5 marks)', 'Plant and equipment:
1. Earthwork: hydraulic excavators and backhoe loaders, bulldozers for cutting and clearing, rock breakers or drilling and blasting equipment for rock, tippers/ dumpers for haulage, motor graders for spreading and shaping.
2. Compaction: vibratory rollers for subgrade and granular layers, smooth-wheel rollers and pneumatic-tyred rollers for bituminous layers, water tankers.
3. Pavement: aggregate crushing and screening plant, wet mix macadam plant, hot mix plant, bitumen distributor and paver finisher.
4. Structures: concrete mixers or a batching plant, needle vibrators and a crane for culverts, drains and retaining walls.
5. Others: total station and levels for setting out, and traffic control signs and barriers because traffic continues during widening.', null, '[{"point": "Earthwork and site clearance: excavators/ backhoe loaders, dozers, rock breakers or drilling and blasting equipment, dumpers/ tippers, motor graders", "marks": 2}, {"point": "Compaction and pavement: vibratory and smooth-wheel rollers, pneumatic-tyred roller, water tankers, hot mix plant, bitumen paver/ distributor, aggregate crushing and screening plant", "marks": 2}, {"point": "Structures and support: concrete mixers/ batching plant, vibrators, cranes, survey instruments (total station, levels), traffic control equipment", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Hill-road alignment and survey stages follow standard highway textbooks (map study, reconnaissance, preliminary survey, final location and detailed survey) and IRC hill-road practice."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2011-case2', 3, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
The Royal Government of Bhutan proposes to construct a road link between Shingkhar (Bumthang) and Gorgan (Lhuntse). The bypass is expected to save travel time and distance and to reduce various risks by avoiding the Thrumshing La pass. Assume you have been assigned the job of route survey.

Part B Q3. The Department of Roads proposes to widen an existing single lane road of length 40 km between Sarpang and Gelephu to double lane. Elaborate the construction steps involved in executing this work. (10 marks)', 'Construction steps:
1. Survey and setting out: fix the centre line and the new road edges, levels and bench marks; identify land, trees and utilities to be cleared or shifted.
2. Traffic management: prepare diversions and signage so that one lane remains open; work in stretches.
3. Site clearance: remove trees, bushes and topsoil from the widening strip.
4. Earthwork: cut or fill to the design levels on the widening side; bench (step) the existing embankment so the new fill bonds with the old; compact in layers at optimum moisture content and check density.
5. Drainage and structures: extend or rebuild culverts, build side drains, retaining and breast walls where needed.
6. Subgrade: prepare and compact the subgrade to the required camber and density.
7. Sub-base and base: lay and compact the granular sub-base and the base course (wet mix macadam or WBM) on the widened part, matching and properly joining the old pavement layers.
8. Bituminous surfacing: apply prime coat on the new base and tack coat on the old surface, then lay the bituminous layers (dense bituminous macadam and bituminous concrete, or surface dressing) over the full double-lane width to give a uniform camber.
9. Shoulders and finishing: construct and compact shoulders, paint road markings, fix signs, kilometre stones and crash barriers.
10. Quality control throughout (material tests, density, thickness, levels, surface regularity) and final inspection and handover.', null, '[{"point": "Preparation: survey and setting out of the widened alignment, land/ clearance, utility shifting, traffic management plan and diversions, site clearance and removal of trees", "marks": 2}, {"point": "Earthwork and structures: cutting/ filling on the widening side, benching of old embankment, retaining walls, extension of culverts and cross-drainage, side drains", "marks": 3}, {"point": "Pavement: subgrade preparation and compaction (OMC, density tests); granular sub-base and base (GSB, WMM/ WBM) on the widened portion with proper joint to old pavement; prime and tack coats; bituminous layers (DBM/ BC or surface dressing) over full width; camber", "marks": 3}, {"point": "Finishing: shoulders, road markings, signs, crash barriers, quality control tests at each stage, handover", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Hill-road alignment and survey stages follow standard highway textbooks (map study, reconnaissance, preliminary survey, final location and detailed survey) and IRC hill-road practice."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, Civil Engineering", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-civil2011-case2', 4, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'As per IS 456:2000 (Table 16), the nominal concrete cover to meet durability requirements for ''moderate'' exposure is', null, 'IS 456:2000 Table 16 gives nominal cover of 20 mm (mild), 30 mm (moderate), 45 mm (severe), 50 mm (very severe) and 75 mm (extreme) exposure.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '50 mm', false, 1), ('B', '45 mm', false, 2), ('C', '20 mm', false, 3), ('D', '30 mm', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a Gantt (bar) chart used for construction scheduling, each activity is shown as', null, 'A Gantt chart lists activities against a time scale, each as a horizontal bar from its start to its finish; it does not show dependencies clearly, unlike network methods.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A vertical bar whose height represents the labour used', false, 1), ('B', 'A horizontal bar whose length represents its duration against a time scale', true, 2), ('C', 'A node connected by arrows to its predecessors', false, 3), ('D', 'A circle whose size represents its cost', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The main difference between PERT and CPM is that PERT', null, 'PERT is probabilistic: te = (a + 4m + b)/6 from three estimates; CPM is deterministic with one duration per activity and is often used for time-cost trade-offs.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Does not use a network diagram', false, 1), ('B', 'Is used only for repetitive construction work', false, 2), ('C', 'Uses three time estimates (optimistic, most likely, pessimistic) for each activity', true, 3), ('D', 'Cannot show the critical path', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In an item rate contract, the contractor', null, 'In an item rate (unit rate) contract the payment is the measured quantity of each item times the quoted rate; a lump sum contract has one fixed sum.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Supplies only labour while the owner supplies materials', false, 1), ('B', 'Is paid actual cost plus a fixed fee', false, 2), ('C', 'Quotes a rate for each item in the bill of quantities and is paid for the quantities actually executed', true, 3), ('D', 'Agrees to complete the whole work for one fixed sum', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'For an equal-leg fillet weld joining plates at 90 degrees, the effective throat thickness is taken as about', null, 'The throat is the perpendicular from the root to the hypotenuse of the weld triangle: s cos 45 = 0.707 s, taken as 0.7 s (IS 800 constant K = 0.7 for 90 degree joints).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Equal to the size of the weld', false, 1), ('B', '0.7 times the size (leg) of the weld', true, 2), ('C', '0.5 times the size of the weld', false, 3), ('D', '1.4 times the size of the weld', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The radius of gyration k of a plane section about an axis is given by (I = moment of inertia about that axis, A = area)', null, 'I = A k^2, so k = sqrt(I/A); it is used in the slenderness ratio (effective length / least k) of columns.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'k = (I/A)^0.5', true, 1), ('B', 'k = (A/I)^0.5', false, 2), ('C', 'k = I/A', false, 3), ('D', 'k = I x A', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The sliding of a gravity retaining wall along its base is mainly resisted by', null, 'Sliding resistance = coefficient of friction x total vertical load (plus any passive resistance in front, often ignored); the active pressure is the force causing sliding.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'civil-engineering'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Civil Engineering): BCSE 2011, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'civil-engineering'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Friction between the base of the wall and the foundation soil', true, 1), ('B', 'The weight of the backfill above the toe only', false, 2), ('C', 'Pore water pressure behind the wall', false, 3), ('D', 'The active earth pressure of the backfill', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
commit;

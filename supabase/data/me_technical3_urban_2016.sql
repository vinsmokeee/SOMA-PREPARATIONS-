-- ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'urban-planning', 'Urban Planning' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'urban-planning') is null then raise exception 'unknown specialisation urban-planning'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Thromde Act of 2007 set out the prerequisites for declaring Thromdes and the functions and responsibilities of the Thromde Tshogde. Which of the following statements is correct?', null, 'The Local Government Act of Bhutan 2009 repealed the Thromde Act 2007 (and the DYT and GYT Chathrims) and now governs Thromdes.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Urban Planning", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'It is replaced by the Land Pooling Rules 2009.', false, 1), ('B', 'It is repealed by the Land Act 2007.', false, 2), ('C', 'It is repealed by the Local Government Act of 2009.', true, 3), ('D', 'It was revised in 2015.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Le Corbusier planned the city of', null, 'Le Corbusier prepared the master plan of Chandigarh, the capital of Punjab and Haryana, in the early 1950s.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Urban Planning", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Chandigarh', true, 1), ('B', 'Colombo', false, 2), ('C', 'Thimphu', false, 3), ('D', 'Singapore', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The urban population of Bhutan as per the Population and Housing Census of Bhutan 2005 was', null, 'The 2005 census counted about 30.9% (about 31%) of the population in urban areas; the 2017 census gave 37.8%.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Urban Planning", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '15%', false, 1), ('B', '21%', false, 2), ('C', '31%', true, 3), ('D', '50%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The first Five Year Plan of Bhutan, which influenced urbanisation and urban development, was started in', null, 'Bhutan''s planned development began with the First Five Year Plan in 1961.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Urban Planning", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1971', false, 1), ('B', '1961', true, 2), ('C', '1958', false, 3), ('D', '1981', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'There is a shortage of residential housing in Thimphu for the ________ group.', null, 'Market rents in Thimphu are high; the shortage of affordable housing affects low- and middle-income households, which public housing (NHDCL) targets.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Urban Planning", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above.', false, 1), ('B', 'expert', false, 2), ('C', 'low income and middle income', true, 3), ('D', 'high income', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The majority of housing finance in Bhutan is provided by', null, 'Most housing loans come from financial institutions (banks and other lenders); personal savings and government funding play a smaller role.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Urban Planning", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Personal Finance', false, 1), ('B', 'the Finance Ministry', false, 2), ('C', 'the National Pension and Provident Fund', false, 3), ('D', 'Financial Institutions', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Changjiji Government housing complex in Thimphu has been developed on a 43-acre acquired land that has _______ units (approximately), with a theatre, football and futsal stadium, primary school and a recreational park.', null, 'Changjiji is described as a roughly 700-unit low-cost housing complex (NHDCL later counted 724 units, including 48 commercial).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["The about-700-unit figure is from The Bhutanese (''Changjiji low cost housing complex'', https://thebhutanese.bt/?p=28110); NHDCL later counts 724 units. The 43-acre figure could not be confirmed: an urban planner should check."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Urban Planning", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '400', false, 1), ('B', '500', false, 2), ('C', '600', false, 3), ('D', '700', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Norzin Lam of Thimphu has gone through an informal renewal phase due to', null, 'Rising land values and rents in the town centre (economic pressure) drove owners to rebuild or convert old buildings along Norzin Lam.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Paper''s intended key (economic pressure: rising land values and rents); an urban planner should confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Urban Planning", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'political pressure.', false, 1), ('B', 'economic pressure.', true, 2), ('C', 'modernisation of family members of owners.', false, 3), ('D', 'pressure from the financial institutions to take loans from them.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In 2016 Thimphu Thromde was constructing a roadside footpath from Babesa to Changlimithang. Which of the following statements is the least applicable to this project?', null, 'A footpath separates pedestrians from vehicles, encourages walking and jogging and lowers environmental impact; it has nothing to do with a tram line.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Urban Planning", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Constructing an environment-friendly tram line.', true, 1), ('B', 'Reduce the environmental impact in the urban environment.', false, 2), ('C', 'Encourage walkers and joggers.', false, 3), ('D', 'Minimise vehicular and pedestrian conflict.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Changlimithang stadium in Thimphu was redeveloped to', null, 'Changlimithang was rebuilt in 2007-2008 for the Coronation of the Fifth King and the centenary of the monarchy (November 2008).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Urban Planning", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'celebrate the Coronation of His Majesty the 5th King of Bhutan.', true, 1), ('B', 'host the SAARC Summit.', false, 2), ('C', 'celebrate the admission of Bhutan to the United Nations.', false, 3), ('D', 'host the Asian Cup football.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Thromde Tshogde is chaired by', null, 'Under the Local Government Act 2009 the elected Thrompon heads the Thromde and chairs the Thromde Tshogde.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Urban Planning", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the Executive Secretary', false, 1), ('B', 'the Cabinet Secretary', false, 2), ('C', 'the MoWHS Secretary', false, 3), ('D', 'the Thrompon', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Local area plans are prepared by the urban planning team for discussion with the public in', null, 'Draft local area plans are presented to landowners and residents in open public consultation meetings.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Urban Planning", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'closed-door meetings.', false, 1), ('B', 'open consultation meetings.', true, 2), ('C', 'the Office of the Executive Secretary.', false, 3), ('D', 'the Office of Dasho Dzongdag.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Urban renewal programmes are initiated by local governments to', null, 'Urban renewal aims to upgrade the infrastructure and built fabric of a run-down area and bring back its vitality.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Urban Planning", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'increase the property tax.', false, 1), ('B', 'promote a uniform size and colour of the buildings.', false, 2), ('C', 'improve the physical infrastructure and revive the vibrancy of the area.', true, 3), ('D', 'respond to the pressure from the residents of the area.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Construction of buildings around Tashichhodzong is not permitted in order to', null, 'Tashichhodzong is a national icon (seat of government and the Central Monk Body); a no-build zone around it keeps its sanctity and setting.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Urban Planning", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'reduce the entrance of vehicular traffic.', false, 1), ('B', 'retain the sanctity of the national icon.', true, 2), ('C', 'reduce the cost of land in the vicinity.', false, 3), ('D', 'allow the people to participate in the annual Tshechu.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutanese are migrating to economically active areas mostly from', null, 'The eastern Dzongkhags (e.g. Trashigang, Mongar, Pemagatshel) have the largest net out-migration, mainly to Thimphu and other western towns.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Urban Planning", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the Eastern region', true, 1), ('B', 'the Central region', false, 2), ('C', 'the Southern region', false, 3), ('D', 'the Western region', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT a significant cause of rural-urban migration in Bhutan?', null, 'Higher urban incomes, lack of modern jobs and hard rural work push and pull people to towns; low-interest housing loans are not a significant cause.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Urban Planning", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Low-interest housing loans in the urban areas.', true, 1), ('B', 'Lack of modern employment in the rural areas.', false, 2), ('C', 'Harsh working conditions in the rural areas.', false, 3), ('D', 'High income in the urban areas.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on preparing a layout plan for a neighbourhood shopping area.

a) Describe the process of land acquisition from the registered landowners for the preparation of a layout plan for a neighbourhood shopping area. (2 marks)', 'a) The local government first identifies the need for a neighbourhood shopping area and a suitable site. Because the land belongs to registered owners, it is acquired for a public purpose under the Land Act of Bhutan 2007 through the National Land Commission (Secretariat): the acquisition is proposed and notified; the plots are surveyed and checked against the Thram; the landowners are consulted; and they are compensated either with substitute land or in cash at the approved land compensation rates (set by the Property Assessment and Valuation Agency), together with compensation for structures and crops. The title is then transferred to the State/ Thromde. (Where owners agree, land pooling can be used instead, so owners keep part of their land as serviced plots.)', null, '[{"point": "Need and site identified; acquisition for public purpose under the Land Act 2007 through the National Land Commission (Secretariat); notification and survey/ verification of plots and Thram; consultation with owners; compensation by substitute land or cash at the approved land compensation rates (PAVA); transfer of title; alternative: land pooling", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific procedure (Land Act 2007 acquisition, layout approval): an urban planner must check the model answer against the current Land Act/ Land Rules and Thromde procedures."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Urban Planning", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2016-s1', 1, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on preparing a layout plan for a neighbourhood shopping area.

b) Once the land is acquired, briefly describe the process of preparing a layout plan for seeking approval from higher authorities. (2 marks)', 'b) The planning team surveys the site (topographic and cadastral survey, existing roads, water, drainage and power), studies the catchment population and the demand for shops and services, and fixes requirements: plots for shops, access roads, parking, footpaths, open space and utilities. A draft layout plan with its development control regulations is prepared, presented in public and stakeholder consultation, revised, and then submitted by the Thromde/ Dzongkhag to the competent authority (in 2016 the Ministry of Works and Human Settlement; now the Department of Human Settlement) for approval.', null, '[{"point": "Surveys (topographic, cadastral, existing services); analysis and requirements (shops, parking, roads, open space, utilities); draft layout and DCR; public/ stakeholder consultation and revision; submission through the Thromde/ Dzongkhag to the competent authority (MoWHS/ now the Department of Human Settlement) for approval", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific procedure (Land Act 2007 acquisition, layout approval): an urban planner must check the model answer against the current Land Act/ Land Rules and Thromde procedures."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Urban Planning", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2016-s1', 2, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on preparing a layout plan for a neighbourhood shopping area.

c) Who implements the layout plan and what is the first step of implementing the layout plan? (1 mark)', 'c) The layout plan is implemented by the local government - the Thromde (or the Dzongkhag administration for a town without a Thromde). The first step is to set out the plan on the ground: survey, demarcate and peg the plot boundaries and road alignments, after which infrastructure is built and plots are allotted.', null, '[{"point": "The Thromde (or Dzongkhag for a non-Thromde town) implements; first step: demarcate/ set out the plots and roads on the ground (survey and pegging) - then infrastructure and plot allotment", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific procedure (Land Act 2007 acquisition, layout approval): an urban planner must check the model answer against the current Land Act/ Land Rules and Thromde procedures."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Urban Planning", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2016-s1', 3, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'S1c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S1c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S1c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Demographic information is a prerequisite for preparing a structure plan. Describe why this is required and how you would obtain such data.', 'Why it is needed: a structure plan provides land and services for the people who will live and work in the town over 20 years or more, so the planner must know how many people there are now, how many there will be, and what kind of people they are. The present and projected population decide how much land is needed for housing, commerce, industry and open space, and the capacity of roads, water supply, sewerage and solid waste systems. Its distribution and density show where growth should go. The age and sex structure shows how many schools, health facilities, playgrounds and facilities for the elderly are needed; household size shows the number of dwellings required; income and employment data show the demand for affordable housing and for land for jobs; and migration trends (rural-urban migration in Bhutan) show how fast the town will grow.
How to obtain it: the Population and Housing Census of Bhutan and the statistical yearbooks of the National Statistics Bureau; Dzongkhag and Thromde records (civil registration, census/ household registers, building permits, tax and utility connection records); school enrolment and health records; and, where data are missing, the planner''s own household and socio-economic surveys of the planning area. From these the population is projected for the plan period (e.g. by growth-rate or cohort-component methods, adjusted for migration).', null, '[{"point": "Why: plan is for people - present population and projected population over the plan period decide land needed for housing, jobs, roads and services; density and distribution; age-sex structure (schools, health, elderly care), household size (number of dwellings), income/ employment (affordability, economic land), migration trends", "marks": 3}, {"point": "How: Population and Housing Census (NSB), surveys and statistical yearbooks, civil registration/ Thromde and Dzongkhag records, household/ socio-economic surveys, building and utility connection counts, school/ health records; then projections (growth rate, cohort method)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Urban Planning", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A geographic information system (GIS) is an important tool for the preparation of urban development plans. Give a short description of two important features of GIS that planners use in preparing a local area plan in our hilly areas.', '1. Overlay of spatial data layers (suitability analysis). GIS stores each kind of information as a layer - contours/ digital elevation model, slope classes, geology and soils, landslide and flood hazard zones, rivers and drainage, forest, cadastral plots and existing buildings and roads. By overlaying these layers and applying rules (for example excluding land steeper than the buildable limit, river buffers and hazard zones) the planner quickly finds which land is safe and suitable for development and which must be protected - essential in Bhutan''s steep, landslide-prone valleys.
2. Terrain (3D) analysis linked to an attribute database. From the elevation model GIS calculates slope, aspect, cut-and-fill and road gradients, so road alignments, plot layouts and drainage can follow the contours, and views of landmarks can be tested. Each map feature is linked to data (owner, Thram number, plot area, land use), so the planner can query plots, calculate land contributions for land pooling, measure areas and distances, create buffers and produce accurate plan maps for consultation and approval.', null, '[{"point": "Feature 1 described: spatial data layers and overlay analysis - topography/ slope (from DEM/ contours), geology, landslide/ flood hazard, drainage, cadastral plots, existing land use and buildings overlaid to find suitable and unsuitable land (e.g. slopes above the buildable limit, river buffers)", "marks": 2.5}, {"point": "Feature 2 described: e.g. terrain/ 3D analysis (slope, aspect, cut-and-fill, road gradients and alignment, visibility), or linking maps with attribute databases (land records/ Thram, ownership, plot areas for land pooling) and producing accurate maps/ queries/ buffers; applied to hilly LAPs", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Urban Planning", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
The concept of the neighbourhood unit has been widely followed since the twentieth century. Examine this concept.

Q1. Give at least three principles of the neighbourhood unit that will enhance the quality of life. (15 marks)', 'The neighbourhood unit was set out by Clarence Perry (1929) for the New York Regional Plan. Its main principles and how they enhance the quality of life:
1. Size and the school at the centre - the unit houses the population needed to support one elementary school (about 5,000-9,000 people on about 160 acres), and the school and community buildings stand at the centre within about a quarter-mile (400 m, 5-10 minutes) walk of every home. Children can walk to school safely, and daily needs are close by, saving time and travel.
2. Arterial roads as boundaries and a local internal street system - main roads run around the unit, not through it; internal streets are designed only for local traffic and discourage through traffic. This gives quiet, safe streets with less noise, pollution and accidents.
3. Open spaces - about a tenth of the area is set aside for small parks and playgrounds spread through the unit, giving recreation, health and green relief.
4. Institutions and local shops - community buildings are grouped around a central place, and local shops are placed at the edge of the unit near traffic junctions (and next to neighbouring units). Residents meet at the centre, which builds a sense of community and identity, while commercial traffic stays at the edges.', null, '[{"point": "Principle 1 explained with how it improves life: size based on population served by one elementary school; walking distance (about 400 m/ quarter mile, 5-10 minutes) to the school at the centre", "marks": 5}, {"point": "Principle 2: boundaries formed by arterial roads; internal streets for local traffic only, discouraging through traffic - safety, quiet, children walk to school", "marks": 5}, {"point": "Principle 3: open space/ parks (about 10% of area), community institutions grouped at the centre, local shops at the edges/ corners at traffic junctions - social interaction, convenience, sense of community", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Urban Planning", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2016-case1', 1, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
The concept of the neighbourhood unit has been widely followed since the twentieth century. Examine this concept.

Q2. Discuss the shortcomings of the principles you have chosen. (15 marks)', '1. Size tied to one elementary school: the population a school needs varies with birth rates and school policy, and many households (young adults, the elderly) have no school-age children, so a plan built around one school can become outdated; it also assumes a fairly uniform, low density.
2. Arterial roads as boundaries and inward-looking streets: units become isolated ''islands''; the busy arterials around them act as barriers to walking and cycling between neighbourhoods, and all traffic is pushed onto those roads, causing congestion. Units can also become socially uniform, encouraging segregation by income or group.
3. Open space and central institutions: the open space standard and the central grouping use a lot of land and give a low density, which raises infrastructure costs and encourages car use for work and larger shopping trips.
4. Local shops at the edges: a few thousand people may not support viable shops, and modern retail serves much larger catchments, so local shops struggle; the concept is mainly residential, with little room for jobs (limited mixed use).
5. In general the idea assumes that physical design alone creates community (physical determinism); social ties depend also on culture, income, tenure and time. It is easier to apply on flat green-field sites than in existing or hilly towns.', null, '[{"point": "School-based size: rigid, depends on one school; school catchments change; small/ older households have no children; does not suit varied densities", "marks": 4}, {"point": "Inward-looking, arterial boundaries: isolates units, social segregation/ homogeneous ''enclaves'', boundaries become barriers to walking; depends on cars for anything outside; traffic concentrated on arterials", "marks": 4}, {"point": "Shops at edges/ institutions: small shops may not be viable at that population; modern retail serves larger catchments; mixed use limited (mainly residential)", "marks": 4}, {"point": "General: physical determinism - design alone does not create community; hard to apply to existing/ hilly towns; land-hungry, low density", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Urban Planning", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2016-case1', 2, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 1
The concept of the neighbourhood unit has been widely followed since the twentieth century. Examine this concept.

Q3. Articulate whether such a concept is applicable in the context of Bhutan. (20 marks)', 'The concept is applicable in Bhutan, but only in an adapted form.
Why it fits: Bhutanese towns are small and compact, and most people still walk for daily needs. The Thimphu Structure Plan (2002-2027) already organises the valley into ''urban villages'', each with a local centre with a school, shops, open space and services within walking distance - a neighbourhood-unit idea. Local area plans prepared through land pooling set aside land for schools, playgrounds, community buildings and local markets. Planning walkable units reduces car use and congestion, keeps children safe on the way to school, strengthens community life and social cohesion in line with Gross National Happiness, and uses land and infrastructure efficiently.
Constraints: much urban land is steep, so a uniform 400 m walking radius and regular layouts are hard to achieve; slopes, landslide and flood zones and river buffers break up the land. Many towns are too small to fill a full unit with its own school. Bhutanese towns traditionally mix uses (shops below, homes above), unlike Perry''s mainly residential unit. Land is privately owned in small plots, and car ownership is rising quickly.
Adaptations: size units by walking time and terrain rather than a fixed radius; provide footpaths, stairs and city-bus links between units; allow mixed use and a local centre in each unit; share schools and facilities between adjoining units in small towns; obtain land for open space and facilities through land pooling; protect paddy land and traditional settlement patterns; keep through traffic on the main roads.
Examples: the urban villages and local area plans of Thimphu (e.g. Babesa, Langjophakha), the Changjiji housing area with its school, playgrounds and park, and planned neighbourhoods in Phuentsholing and Gelephu.
Conclusion: the neighbourhood unit is a useful framework for Bhutan if it is adjusted to hilly terrain, mixed-use traditions, small populations and local land tenure.', null, '[{"point": "Position stated: applicable with adaptation", "marks": 2}, {"point": "Supporting points: compact walkable units suit small towns; Thimphu Structure Plan urban villages/ urban village nodes, LAPs with schools, shops, open space; reduces car dependence and congestion; child safety; community and social cohesion (GNH)", "marks": 6}, {"point": "Constraints: steep terrain makes 400 m walking radius and regular layouts hard; small/ low populations; land ownership/ land pooling; mixed-use tradition (shops below houses); car growth; hazards and river buffers; limited budget", "marks": 6}, {"point": "Adaptations: size by terrain and walking time, not radius; mixed use and local centres; footpaths, stairs, public transport links; schools/ facilities shared; use land pooling to get open space and facilities; respect traditional settlement patterns and farmland", "marks": 4}, {"point": "Bhutanese examples (Thimphu urban villages, Changjiji, LAPs such as Babesa, Langjophakha, Gelephu/ Phuentsholing plans) and conclusion", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Urban Planning", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2016-case1', 3, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
The layout plan for Tshongdu town in Paro has been prepared in three phases. The town is almost built up and is economically active. It has a combination of traditional two-storeyed buildings and modern buildings of more than four storeys. Study the layout plan below and give your critical comments so that the local government can prepare itself to make interventions.
(The layout plan shows the town as a narrow strip between the Paro Chhu and the paddy fields, with the main road along the river, the existing RBP compound, a central plaza with an amphitheatre, a children''s park, a weekly market, an open space, a fuel station, the road to the museum, and the existing and proposed municipal offices. The paper''s photographs showed the town set in the paddy fields of the valley, the central plaza with a Manidungkhor and an amphitheatre, and streets lined with traditional two-storey row buildings next to taller modern buildings, with cars parked along the streets.)

Q1. How would you organise yourself in carrying out such a study? (5 marks)', '1. Form a team: an urban planner (leader), an architect/ urban designer and a heritage specialist, civil/ traffic and water/ drainage engineers, a surveyor/ GIS officer, working with the Thromde/ Dzongkhag.
2. Desk study: collect and review the three phases of the layout plan, the development control regulations, the cadastral map and earlier reports.
3. Field survey: map the existing land use; building heights, condition, age and architectural style; traffic, parking and footpaths; drainage, water, sewerage and solid waste; open spaces, the plaza and the riverbank; photographs.
4. Consultation: meet building owners, shopkeepers, residents, the Thromde/ Dzongkhag and agencies (police, tourism).
5. Analysis and report: identify issues, opportunities and constraints, prepare proposals and a work plan with a timeline.', null, '[{"point": "Team/ stakeholders: planner, architect/ urban designer, engineers, surveyor/ GIS, heritage expert; Thromde/ Dzongkhag, building owners, shopkeepers, residents", "marks": 1.5}, {"point": "Data: review earlier layout plans and DCR; base map; site survey of land use, building heights/ condition/ style, roads, parking, footpaths, drainage, open spaces, river; photographs", "marks": 2}, {"point": "Consultation, analysis (issues/ SWOT), proposals and work plan/ timeline", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Urban Planning", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2016-case2', 1, null, null, (select id from public.specialisations where code = 'urban-planning'), '/papers/me/tech3-urban-2016-paro-layout.png')
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
The layout plan for Tshongdu town in Paro has been prepared in three phases. The town is almost built up and is economically active. It has a combination of traditional two-storeyed buildings and modern buildings of more than four storeys. Study the layout plan below and give your critical comments so that the local government can prepare itself to make interventions.
(The layout plan shows the town as a narrow strip between the Paro Chhu and the paddy fields, with the main road along the river, the existing RBP compound, a central plaza with an amphitheatre, a children''s park, a weekly market, an open space, a fuel station, the road to the museum, and the existing and proposed municipal offices. The paper''s photographs showed the town set in the paddy fields of the valley, the central plaza with a Manidungkhor and an amphitheatre, and streets lined with traditional two-storey row buildings next to taller modern buildings, with cars parked along the streets.)

Q2. What are the shortcomings of this plan? List at least five of them, giving reasons. (5 marks)', '1. Linear strip development: the town is a long, narrow strip squeezed between the Paro Chhu and the paddy fields, so distances along it are long and there is little room for growth without taking farmland.
2. Through traffic on the main street: the main road along the river carries through traffic (to Thimphu, the airport and the museum) through the commercial core, causing congestion and conflict with pedestrians.
3. Inadequate parking: there is no planned parking area; cars line the streets and reduce space for walking and the view of the buildings.
4. Mixed building heights and loss of character: taller modern buildings stand next to traditional two-storey rows, breaking the skyline and harming the town''s heritage character, and creating unfairness among owners.
5. Poor pedestrian facilities: narrow or missing footpaths and few pedestrian-only spaces.
6. Scattered public facilities: the existing and proposed municipal offices are at one end and the weekly market at the other, so services are spread along the strip.
7. Limited green space and a weak relationship with the river: the riverbank is not developed as a public space, and buildings close to the river are exposed to flood risk.', null, '[{"point": "Any five with reasons, 1 mark each: linear strip squeezed between river and paddy fields - long distances, no room to grow; main road/ highway through the town - through traffic and pedestrian conflict; parking shortage - cars on streets; mixed heights (two-storey traditional next to 4-5 storey modern) - broken skyline, loss of character; inadequate footpaths/ pedestrian space; facilities scattered (municipal office at one end, market at the other); riverbank/ flood risk and limited river buffer; little green/ open space in the built-up core; drainage/ services; encroachment on paddy land", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Urban Planning", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2016-case2', 2, null, null, (select id from public.specialisations where code = 'urban-planning'), '/papers/me/tech3-urban-2016-paro-layout.png')
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
The layout plan for Tshongdu town in Paro has been prepared in three phases. The town is almost built up and is economically active. It has a combination of traditional two-storeyed buildings and modern buildings of more than four storeys. Study the layout plan below and give your critical comments so that the local government can prepare itself to make interventions.
(The layout plan shows the town as a narrow strip between the Paro Chhu and the paddy fields, with the main road along the river, the existing RBP compound, a central plaza with an amphitheatre, a children''s park, a weekly market, an open space, a fuel station, the road to the museum, and the existing and proposed municipal offices. The paper''s photographs showed the town set in the paddy fields of the valley, the central plaza with a Manidungkhor and an amphitheatre, and streets lined with traditional two-storey row buildings next to taller modern buildings, with cars parked along the streets.)

Q3. If you were to prepare an urban renewal programme for this area, what are the major changes that you would suggest? Support your justification with sketches if necessary. (20 marks)', 'Major changes for an urban renewal programme:
1. Traffic and movement: divert through traffic (to Thimphu, the airport and the museum) to a bypass or the opposite bank; make the main shopping street a slow, shared or pedestrian-priority street, at least at weekends and festivals; add continuous footpaths, safe crossings and cycle lanes; plan service hours for deliveries.
2. Parking: build off-street parking at the entrances of the town (for example next to the weekly market and near the fuel station) and remove most on-street parking from the core; introduce parking fees and time limits.
3. Heritage and built form: declare the traditional two-storey rows a heritage precinct and help owners repair them; set design codes and height limits for new buildings so that they step down towards the heritage rows; require modern buildings to improve their facades with traditional elements (rabsel windows, roofs, colours); control signboards.
4. Public spaces and the river: develop a riverside promenade and park along the Paro Chhu with a flood buffer; improve the central plaza with the Manidungkhor and amphitheatre as the town''s civic heart for events; link the plaza, children''s park and open spaces with green pedestrian routes; plant street trees and add benches, lighting and public toilets.
5. Infrastructure: upgrade drainage and sewerage, move power and telecom cables underground, improve solid waste collection and street lighting, and plan for fire access and earthquake safety.
6. Land use and economy: encourage mixed use with shops, cafes, crafts and tourist services on ground floors; upgrade the weekly market; set an urban growth boundary to protect the paddy fields that give Paro its character.
Sketch (described): a plan of the strip showing a bypass on the outer side, a pedestrian core between the plaza and the market, parking at both ends, a riverside promenade, and green links to the park and open space; a section showing two-storey heritage rows with new buildings stepping up behind.
These changes would make the town safer, more attractive and better for both residents and tourists while keeping its heritage.', null, '[{"point": "Traffic and movement: bypass/ divert through traffic, one-way or traffic-calming on the main street, pedestrianise the core street/ plaza (shared street), continuous footpaths, cycle routes", "marks": 4}, {"point": "Parking: off-street/ peripheral parking (e.g. near the weekly market or entry), parking charges, remove on-street parking from the core", "marks": 3}, {"point": "Heritage and built form: conservation of the traditional two-storey rows; height control/ design codes for new buildings; facade improvement of modern buildings to traditional style; uniform roofs/ colours", "marks": 4}, {"point": "Public spaces and river: riverside promenade/ park with flood buffer, improved central plaza, green links to the children''s park and open space, street trees and furniture", "marks": 4}, {"point": "Infrastructure and services: drainage, underground utilities/ cables, sewerage, solid waste, street lighting; disaster safety", "marks": 3}, {"point": "Land use/ economy and process: mixed use, tourism-oriented shops/ hotels, weekly market upgrade, protect paddy fields/ growth boundary; sketch/ phasing; participation", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Urban Planning", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2016-case2', 3, null, null, (select id from public.specialisations where code = 'urban-planning'), '/papers/me/tech3-urban-2016-paro-layout.png')
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case 2
The layout plan for Tshongdu town in Paro has been prepared in three phases. The town is almost built up and is economically active. It has a combination of traditional two-storeyed buildings and modern buildings of more than four storeys. Study the layout plan below and give your critical comments so that the local government can prepare itself to make interventions.
(The layout plan shows the town as a narrow strip between the Paro Chhu and the paddy fields, with the main road along the river, the existing RBP compound, a central plaza with an amphitheatre, a children''s park, a weekly market, an open space, a fuel station, the road to the museum, and the existing and proposed municipal offices. The paper''s photographs showed the town set in the paddy fields of the valley, the central plaza with a Manidungkhor and an amphitheatre, and streets lined with traditional two-storey row buildings next to taller modern buildings, with cars parked along the streets.)

Q4. Prioritise two of your proposals, with justification, to enable the Chief Executive Officer of the town to discuss them in the Thromde meeting and mobilise resources for implementation. (20 marks)', 'Priority 1 - Traffic and parking management with a pedestrian-priority core.
Justification: congestion and on-street parking are the most visible daily problems; they endanger pedestrians, hurt business and spoil the view of the heritage street. Solving them is a precondition for the other proposals (a promenade or plaza cannot work while the street is a car park). It benefits residents, shopkeepers and tourists at once and can show quick results.
Implementation and resources: identify land for two off-street parking areas at the town entrances (Thromde/ government land or through land pooling); prepare a cost estimate and design; phase it - first parking rules, signs and fees, then the parking areas, then the pedestrian-priority street and footpaths. Funding: the Thromde/ Dzongkhag budget and government capital grants, revenue from parking fees, and possibly a public-private partnership for operating the parking. Consult shopkeepers and the police (traffic) before the Thromde meeting.
Priority 2 - Conservation of the traditional streetscape with a design code for new buildings.
Justification: the traditional two-storey rows and the plaza are what make Tshongdu distinct and attractive to tourists; uncontrolled tall buildings are steadily destroying this character, and owners of traditional buildings feel treated unfairly. Acting now prevents irreversible loss, supports the tourism economy and gives clear, fair rules to all owners.
Implementation and resources: amend the development control regulations to declare a heritage precinct with height and design rules; offer owners incentives (repair grants or soft loans, tax relief, transfer of development rights or extra height elsewhere, technical help from the heritage authority); seek support from the Department of Culture/ heritage funds and development partners; carry out facade improvement in phases street by street.
For the Thromde meeting the CEO should present for each proposal the problem, the benefits, the cost estimate, the funding sources, the phasing and timeline, and the stakeholders'' views, so that the Tshogde can approve the budget and the regulations.', null, '[{"point": "Proposal 1 named (e.g. traffic and parking management: off-street parking + pedestrian-priority core)", "marks": 2}, {"point": "Justification 1: most urgent problem, safety, benefits everyone/ businesses/ tourists, makes other proposals possible; quick wins", "marks": 5}, {"point": "Implementation/ resources 1: land (Thromde/ pooling), cost estimate, phasing, funding (Thromde budget, government grant, parking fees, PPP), stakeholders", "marks": 3}, {"point": "Proposal 2 named (e.g. heritage conservation and facade/ design code, or riverside promenade and plaza)", "marks": 2}, {"point": "Justification 2: identity, tourism economy, prevents further loss, fairness between owners", "marks": 5}, {"point": "Implementation/ resources 2: DCR amendment, incentives/ grants to owners, donors/ heritage funds, phasing; how presented to the Thromde (cost, benefit, timeline)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "source": {"title": "BCSE 2016 Main Examination, Technical Paper III, Urban Planning", "year": 2016, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2016-case2', 4, null, null, (select id from public.specialisations where code = 'urban-planning'), '/papers/me/tech3-urban-2016-paro-layout.png')
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2016 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under the Local Government Act of Bhutan 2009 (as amended in 2014), a Thromde is declared by', null, 'The amended Act gives Parliament the power to declare (and change) Thromdes on the Government''s recommendation.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the Thromde Tshogde itself', false, 1), ('B', 'the Ministry of Home Affairs alone', false, 2), ('C', 'Parliament, on the recommendation of the Government', true, 3), ('D', 'the Dzongkhag Tshogdu', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a core principle of New Urbanism?', null, 'New Urbanism (Congress for the New Urbanism, 1993) promotes compact, walkable, mixed-use neighbourhoods with diverse housing and good public spaces, as an alternative to sprawl.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'High-rise towers set far apart in large open spaces', false, 1), ('B', 'Walkable, mixed-use neighbourhoods with a range of housing types', true, 2), ('C', 'Strict separation of residential, commercial and industrial uses', false, 3), ('D', 'Low-density, car-oriented suburbs with cul-de-sacs', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Under an urban zoning plan, a local government mainly', null, 'Zoning divides a planning area into zones (precincts) and sets, for each, the permitted uses, density, height, coverage and setbacks.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'decides who may own land in the town', false, 1), ('B', 'fixes the price of land in each area', false, 2), ('C', 'plans only the national system of open spaces', false, 3), ('D', 'divides the town into zones with rules on permitted uses and the intensity of building', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Speed humps, raised crossings, kerb extensions and narrowed carriageways on residential streets are measures of', null, 'Traffic calming uses physical design to slow vehicles and make local streets safer for pedestrians and residents.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'ramp metering', false, 1), ('B', 'grade separation', false, 2), ('C', 'traffic calming', true, 3), ('D', 'tidal-flow lanes', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the Bhutan Building Regulation 2018, which body grants a building permit for a building within a Thromde?', null, 'Building permits within a Thromde are issued by the Thromde as the competent authority; in rural areas the Dzongkhag/ Gewog issue them.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The Thromde (municipal authority)', true, 1), ('B', 'The Royal Audit Authority', false, 2), ('C', 'The National Land Commission', false, 3), ('D', 'The Ministry of Finance', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In Paro Tshongdu town, owners of the traditional two-storey buildings were not allowed to replace them with taller buildings because the restriction', null, 'The two-storey restriction on Tshongdu''s traditional row buildings has applied since the town''s first layout plan to protect its traditional streetscape (BBS report, https://www.bbs.bt/news/?p=99062).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'came from the Land Pooling Rules', false, 1), ('B', 'was required by the airport''s flight path', false, 2), ('C', 'was imposed by the financial institutions', false, 3), ('D', 'was set in the first layout plan to keep the town''s traditional character', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Bhutanese traditional architectural features (painted wooden frontages, rabsel windows, sloping roofs) are required for new buildings in Bhutan mainly to', null, 'Traditional architecture is mandated (royal decree of 1998; now in the building regulations and architectural guidelines) to keep Bhutan''s distinct cultural identity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'preserve the country''s cultural identity and visual character', true, 1), ('B', 'meet the requirements of financial institutions', false, 2), ('C', 'increase the floor area of buildings', false, 3), ('D', 'reduce construction costs', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The term ''smart growth'' in urban planning mainly refers to', null, 'Smart growth concentrates growth in compact, walkable, transit-served, mixed-use places and protects farmland and open space.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'building only high-tech industries in a town', false, 1), ('B', 'compact, walkable, mixed-use development that makes use of existing infrastructure and protects open land', true, 2), ('C', 'unlimited expansion of the city along highways', false, 3), ('D', 'allowing growth only in the central business district', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Mixed-use zoning in a residential area typically allows', null, 'Mixed-use zoning permits compatible uses (e.g. shops on the ground floor, housing above) under limits set by the development control regulations.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2016, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'any use the owner wishes, without limits', false, 1), ('B', 'industries and warehouses next to housing', false, 2), ('C', 'only single-family houses', false, 3), ('D', 'compatible non-residential uses such as shops and offices alongside housing, within set limits', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N9';
commit;

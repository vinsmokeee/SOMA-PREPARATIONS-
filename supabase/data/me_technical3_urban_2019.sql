-- ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'urban-planning', 'Urban Planning' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'urban-planning') is null then raise exception 'unknown specialisation urban-planning'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT a principle of Intelligent Urbanism?', null, 'Benninger''s ten principles include a balance with nature, a balance with tradition and conviviality; ''transport oriented growth'' is not one of them (the principle is ''balanced movement'').', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Urban Planning", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A balance with tradition.', false, 1), ('B', 'A balance with nature.', false, 2), ('C', 'Conviviality.', false, 3), ('D', 'Transport Oriented Growth.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which year was the Local Government Act of Bhutan 2009 amended?', null, 'The Local Government (Amendment) Act of Bhutan was passed in 2014.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Urban Planning", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2012', false, 1), ('B', '2016', false, 2), ('C', '2017', false, 3), ('D', '2014', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The social reformer Ebenezer Howard published a book titled ''To-morrow: A Peaceful Path to Real Reform'' in 1898, which was later republished as', null, 'The book was reissued in 1902 as ''Garden Cities of To-morrow''.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Urban Planning", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Garden Suburb of London.', false, 1), ('B', 'Model Garden Cities of To-morrow.', false, 2), ('C', 'Garden Cities of To-morrow.', true, 3), ('D', 'To-morrow: A Peaceful Path to Real Reform.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ''Compact City'' or ''City of Short Distances'' concept was first coined in 1973 by', null, 'George Dantzig and Thomas Saaty proposed the compact city in their 1973 book ''Compact City''.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Urban Planning", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'George Dantzig and Thomas L. Saaty', true, 1), ('B', 'Christopher Charles Benninger', false, 2), ('C', 'Patrick Geddes', false, 3), ('D', 'Ebenezer Howard', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ''Compact City'' or ''City of Short Distances'', coined in 1973, is an urban planning and urban design concept which promotes', null, 'The compact city promotes high residential density with mixed land uses and short travel distances.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Urban Planning", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'low residential density with mixed land uses.', false, 1), ('B', 'high residential density with mixed land uses.', true, 2), ('C', 'urban sprawl.', false, 3), ('D', 'medium residential density with mixed land uses.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The concept of the ''rural-urban fringe'' was developed in 1968 by', null, 'R.J. Pryor (1968) defined and developed the rural-urban fringe concept (T.L. Smith first used the term in the 1930s).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Urban Planning", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Christopher Charles Benninger', false, 1), ('B', 'George Dantzig and Thomas L. Saaty', false, 2), ('C', 'Robin J. Pryor', true, 3), ('D', 'T.L. Smith', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The plan of Washington DC was conceived by Pierre Charles L''Enfant and approved by Washington and Jefferson. What pattern of street layout is adopted in Washington DC?', null, 'L''Enfant''s plan laid diagonal and radial avenues over a gridiron of streets.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Urban Planning", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Diagonal and radial streets, superimposed upon the typical gridiron layout.', true, 1), ('B', 'Diagonal streets and grid cross streets.', false, 2), ('C', 'Diagonal and radial streets.', false, 3), ('D', 'Radial streets.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The city should be divided into different ______ so that suitable rules and regulations can be framed for each of them.', null, 'Zoning divides the city into land use zones, each with its own regulations.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Urban Planning", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'planning divisions', false, 1), ('B', 'sectors', false, 2), ('C', 'land use zones', true, 3), ('D', 'planning units', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A single-storey house measuring 15 m x 30 m is proposed to be constructed on a plot measuring 25 m x 40 m. The plot coverage is', null, 'Coverage = 15 x 30 / (25 x 40) = 450/1000 = 45%.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Urban Planning", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '50%', false, 1), ('B', '45%', true, 2), ('C', '35%', false, 3), ('D', '40%', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A house plot measures 1200 sq. m and the total floor area of the multi-storey building on the plot comes to 1800 sq. m. The floor space index is', null, 'FSI = total floor area / plot area = 1800/1200 = 1.5.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Urban Planning", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1.4', false, 1), ('B', '1.8', false, 2), ('C', '1.2', false, 3), ('D', '1.5', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The outlying residential districts of a city are termed', null, 'Outlying residential districts of a city are suburbs (suburban areas).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Urban Planning", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Fringe area', false, 1), ('B', 'Urban sprawl', false, 2), ('C', 'Suburban area', true, 3), ('D', 'Urban node', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The haphazard outgrowth of cities, often mixing land uses in unplanned ways, is most precisely known as', null, 'Urban sprawl is the haphazard, low-density outward growth of a city with unplanned mixed uses.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Urban Planning", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Urban sprawl', true, 1), ('B', 'Urban periphery', false, 2), ('C', 'Strip cities', false, 3), ('D', 'Megalopolis', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The first known town planner, ______, introduced the principles of straight and wide streets.', null, 'Hippodamus of Miletus is regarded as the first town planner (gridiron plan with straight, wide streets).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Urban Planning", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Patrick Geddes', false, 1), ('B', 'Hippodamus', true, 2), ('C', 'Acropolis', false, 3), ('D', 'Le Corbusier', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The share of trips among different modes of transport is called', null, 'Modal split is the share of trips made by each mode of transport.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Urban Planning", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Modal split', true, 1), ('B', 'Modal analysis', false, 2), ('C', 'Modal choice', false, 3), ('D', 'Modal inventory', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The easiest movement, causing the least problem of traffic conflicts, is', null, 'Diverging is less hazardous than merging, and in left-hand traffic (as in Bhutan) diverging to the left is the simplest movement.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Key assumes left-hand traffic (Bhutan): an urban/ transport planner should confirm."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Urban Planning", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'diverging on the right.', false, 1), ('B', 'merging from the right.', false, 2), ('C', 'merging from the left.', false, 3), ('D', 'diverging on the left.', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The establishment of regulations limiting the use to which land is put is called', null, 'Zoning is the legal regulation of how land and buildings may be used.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Urban Planning", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Zoning', true, 1), ('B', 'Sectors', false, 2), ('C', 'Functioning', false, 3), ('D', 'Planning', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A deliberately planned, overall effort to change the urban environment by comprehensive and large-scale adjustment of existing city areas, to secure the present and future needs of city inhabitants, is', null, 'Urban renewal is the comprehensive, planned effort to adjust existing city areas (it includes redevelopment, rehabilitation and conservation).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Urban Planning", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Urban redevelopment', false, 1), ('B', 'CBD', false, 2), ('C', 'Urban development', false, 3), ('D', 'Urban renewal', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Geo-Information Policy 2018 was formulated by the', null, 'The Geo-Information Policy 2018 was published by the National Land Commission Secretariat.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Urban Planning", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Department of Local Governance', false, 1), ('B', 'Ministry of Works & Human Settlement', false, 2), ('C', 'Ministry of Information and Communication', false, 3), ('D', 'National Land Commission Secretariat', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Implementation Guidelines 2018 for National Land Use Zoning were formulated by the', null, 'The National Land Use Zoning Implementation Guidelines 2018 were issued by the National Land Commission Secretariat.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Urban Planning", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'National Land Commission Secretariat', true, 1), ('B', 'Ministry of Works & Human Settlement', false, 2), ('C', 'Ministry of Agriculture and Forests', false, 3), ('D', 'Ministry of Information and Communication', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What do you understand by carbon footprint? Define it and give an example.', 'Carbon footprint is the total amount of greenhouse gases (carbon dioxide, methane, nitrous oxide and others, expressed as tonnes of CO2 equivalent) released directly and indirectly by an individual, household, organisation, product, event or city over a given period or over the life cycle of the product.
It includes direct emissions (e.g. burning petrol in a car, LPG or firewood for cooking) and indirect emissions (e.g. the energy used to make cement and steel for a building, to grow and transport food, or to produce imported goods).
Example: a civil servant who drives a petrol car 20 km a day in Thimphu emits roughly 3-4 kg of CO2 per day from fuel alone; walking, using the city bus or an electric car charged with hydropower would cut this footprint. At city scale, the footprint of Thimphu includes vehicle fuel, construction materials (cement, steel), waste in the landfill (methane) and imported goods; compact, walkable planning reduces it.', null, '[{"point": "Definition: total greenhouse gas emissions (CO2 equivalent) caused directly and indirectly by a person, organisation, product, event or city over a period/ life cycle", "marks": 2}, {"point": "Explanation: includes energy use, transport, food, goods, construction; measured in tonnes CO2e; direct and indirect", "marks": 1.5}, {"point": "Relevant example with emission sources (e.g. a car commute, a building, a household) and/ or ways to reduce", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Urban Planning", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'As an urban planner, how will you integrate energy and emission issues into the plan in a sustainable way?', '1. Land use and transport: plan compact, mixed-use neighbourhoods and growth along transport corridors so daily needs are within walking distance; give priority to footpaths, cycle lanes and reliable public transport; manage parking; support electric vehicles and charging points (Bhutan''s hydropower is clean).
2. Buildings: require energy-efficient design through regulations - solar orientation, insulation and double glazing for cold climates, natural lighting and ventilation; promote solar water heaters and efficient lighting; reduce firewood and diesel heating; use local, low-carbon materials where possible.
3. Infrastructure and services: efficient street lighting (LED), waste segregation, composting and landfill gas capture, water and sewage systems that use less energy; district energy where feasible.
4. Green and blue network: protect forests, rivers and open spaces and plant street trees as carbon sinks and to cool the city.
5. Plan process: prepare an energy and emissions baseline for the town, set targets, assess plan options for their emissions, use incentives (e.g. extra FAR for green buildings), monitor progress and involve residents - in line with Bhutan''s commitment to remain carbon neutral.', null, '[{"point": "Land use and transport: compact, mixed-use, transit-oriented growth; walking/ cycling, public transport, parking management, reduce trip lengths", "marks": 2}, {"point": "Buildings and energy: orientation/ passive solar design, insulation, energy codes, renewable energy (solar, hydro-electric heating/ cooking, EVs), efficient street lighting", "marks": 1.5}, {"point": "Infrastructure, green and governance: green spaces/ trees as sinks, waste-to-energy/ composting, emission baseline and targets, monitoring, incentives, participation", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Urban Planning", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'What are the specific differences between redevelopment, revitalisation and renewal?', 'Urban renewal is the broad, comprehensive term for all planned efforts to improve deteriorating parts of an existing city to meet present and future needs. It is an umbrella that includes redevelopment, rehabilitation and conservation, and it covers physical, social and economic improvement.
Redevelopment is the most drastic part of renewal: where an area has reached an advanced state of decay (unsafe buildings, slums, poor layout), it is cleared - wholly or largely demolished - and rebuilt to a new plan, often with new roads, plot sizes, densities and uses. Example: replacing old shacks and sheds with a planned mixed-use block.
Revitalisation means giving new life - economic, social and cultural - to an area that is declining but whose buildings and structure are still usable. It works mainly with the existing fabric: adaptive reuse of buildings, improved streets and public spaces, new businesses, markets and events, to attract people and investment back. Example: pedestrianising and upgrading an old town core with shops and cafés.
In short: renewal = the overall programme; redevelopment = demolish and rebuild; revitalisation = re-energise what exists.', null, '[{"point": "Renewal: broad, comprehensive umbrella term/ programme for improving deteriorated urban areas (includes redevelopment, rehabilitation, conservation)", "marks": 1.5}, {"point": "Redevelopment: drastic - demolition/ clearance of badly deteriorated areas and rebuilding to a new plan, often with new uses/ layout", "marks": 1.5}, {"point": "Revitalisation: bringing new economic and social life to a declining but structurally sound area, mostly keeping existing fabric (reuse, public spaces, business, events)", "marks": 1.5}, {"point": "Contrast/ example", "marks": 0.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Urban Planning", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'A development company is planning to build a two-storey building on a rectangular parcel that has 100 feet of street frontage and 200 feet of depth. The first storey measures 50 feet by 200 feet, and the second storey measures 50 feet by 200 feet. There are no public rights-of-way or other exceptional development limitations on the parcel. Calculate the Floor Area Ratio and show the detailed calculation.', 'FAR = total built-up (gross) floor area of all floors / area of the plot.
Plot area = 100 ft x 200 ft = 20,000 sq ft (no rights-of-way or other deductions).
Floor area: first storey = 50 x 200 = 10,000 sq ft; second storey = 50 x 200 = 10,000 sq ft; total = 20,000 sq ft.
FAR = 20,000 / 20,000 = 1.0.
(The ground coverage is 10,000/20,000 = 50%: the building covers half the plot and, with two storeys, its floor area equals the plot area.)', null, '[{"point": "Plot area = 100 x 200 = 20,000 sq ft", "marks": 1.5}, {"point": "Total floor area = 2 x (50 x 200) = 20,000 sq ft", "marks": 2}, {"point": "FAR = 20,000/20,000 = 1.0 (with formula stated)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Urban Planning", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Answer the following on transit-oriented development and shrinking cities.

Q1 a) What is Transit-Oriented Development (TOD)? Define it and explain its benefits in environmental, fiscal and social terms. (15 marks)', 'Transit-Oriented Development is the planning of compact, mixed-use, pedestrian-friendly neighbourhoods with relatively high densities of housing, jobs, shops and services within easy walking distance (about 400-800 m, 5-10 minutes) of a public transport station or stop, so that public transport, walking and cycling become the natural choice for daily trips.
Environmental benefits: fewer and shorter car trips, so lower fuel use, greenhouse gas emissions, air pollution and noise; compact growth uses less land, limits sprawl and protects farmland, forests and watersheds.
Fiscal benefits: infrastructure (roads, water, sewers) serves more people per kilometre, lowering cost per head; higher ridership improves the finances of public transport; rising land values near stations can be captured (betterment levies, land pooling, joint development) to fund infrastructure; a stronger tax and business base.
Social benefits: better access to jobs, schools and services for people without cars (the young, elderly, poor, disabled); lower household transport costs; mixed housing types support affordability; walking improves health; lively streets are safer and build community.', null, '[{"point": "Definition: compact, mixed-use, walkable, higher-density development within about 400-800 m (5-10 min walk) of a public transport station/ stop, designed around transit", "marks": 3}, {"point": "Environmental benefits: fewer car trips, lower emissions and air pollution, less energy, less sprawl/ land take, protects farmland and forests", "marks": 4}, {"point": "Fiscal benefits: efficient use of infrastructure, higher ridership and fare revenue, land value capture, lower per-capita service costs, property values and tax base", "marks": 4}, {"point": "Social benefits: access to jobs and services for all incl. non-drivers/ poor, affordable housing options, health (walking), safety, community life, lower household transport costs", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Urban Planning", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2019-case1', 1, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Answer the following on transit-oriented development and shrinking cities.

Q1 b) The World Bank has proposed a framework for guiding TOD plans by assessing together the ''three values'' (3V) of transit stations and their surrounding areas. What are these three values? Define them. (5 marks)', '1. Node value - the importance of the station within the public transport network: how well connected it is (lines, frequency, transfers, centrality) and how many passengers it serves.
2. Place value - the quality of the station area as an urban place: the density and mix of homes, jobs and services within walking distance, street connectivity, walkability and public spaces.
3. Market value - the economic potential of land around the station: unmet market demand, developable land, land prices and the potential for development that can be unlocked and captured to fund the system.
Comparing the three values helps decide where to intensify development, improve the transit node or improve the place.', null, '[{"point": "Node value: importance of the station in the transport network (connectivity, ridership, centrality, frequency, intermodality)", "marks": 2}, {"point": "Place value: quality of the area around the station as a place (density/ mix of jobs, housing, services, walkability, public spaces)", "marks": 2}, {"point": "Market value: potential market/ economic value of land around the station (unmet demand, developable land, land prices) that can be captured", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Urban Planning", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2019-case1', 2, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I
Answer the following on transit-oriented development and shrinking cities.

Q2. Explain the phenomenon of ''shrinking cities''.
(i) What is it?
(ii) What are its causes and consequences?
(iii) What urban planning strategies and measures are adopted to reduce its negative impacts?
(iv) Present some cases. (30 marks)', '(i) Shrinking cities are cities or urban regions that lose a significant share of their population over a sustained period (often decades), usually with economic decline - the opposite of the usual assumption that cities grow.
(ii) Causes: deindustrialisation and loss of the main industries or mines; globalisation and economic restructuring; suburbanisation and sprawl that move residents to the outskirts; demographic change - low birth rates and ageing; out-migration of young people to bigger cities or abroad; political and economic transitions (e.g. after German reunification); disasters, war or depletion of resources.
Consequences: vacant houses, shops and factories and abandoned land; falling property values; a shrinking tax base while the cost of maintaining oversized roads, pipes and schools stays high; closure of schools, hospitals and shops; unemployment, poverty and social problems; an ageing population; a poor city image that drives further decline.
(iii) Planning strategies: accept shrinkage and plan for it (''right-sizing'' or ''smart decline'') rather than planning for growth that will not come; demolish surplus or derelict housing and consolidate population in viable neighbourhoods; turn vacant land into parks, green corridors, urban farms and storm-water areas; set up land banks to manage abandoned property; decommission or downsize infrastructure and concentrate services; reuse heritage and industrial buildings for culture, education and new businesses; diversify the economy (services, knowledge, tourism); improve quality of life to attract and keep residents; regional cooperation and community participation.
(iv) Cases: Detroit, USA - lost more than half its population after the decline of the car industry; responded with demolition programmes, land bank, urban agriculture and the ''Detroit Future City'' framework. Youngstown, Ohio - its 2010 plan openly planned for a smaller city. Leipzig and other East German cities - after 1990 lost residents to the West; the federal ''Stadtumbau Ost'' programme demolished surplus flats and upgraded centres, and Leipzig has since grown again. Many towns in Japan and rural Europe are shrinking because of ageing. In Bhutan, rural-urban migration has left empty houses (gungtong) in many villages - a rural form of the same process.', null, '[{"point": "(i) Definition: cities/ urban areas with sustained, significant population loss (and often economic decline) over years", "marks": 4}, {"point": "(ii) Causes: deindustrialisation/ economic restructuring, suburbanisation/ sprawl, demographic change (low fertility, ageing), out-migration, political change (post-socialist), disasters/ resource depletion", "marks": 7}, {"point": "(ii) Consequences: vacant/ abandoned buildings and land, falling property values and tax base, under-used and costly infrastructure, service cuts, unemployment, poverty, crime, social segregation, ageing", "marks": 7}, {"point": "(iii) Strategies: right-sizing/ ''smart decline'', demolition of surplus housing, greening vacant land (urban agriculture, parks), land banks, concentrating services, economic diversification, reuse of heritage, regional cooperation, attracting newcomers", "marks": 8}, {"point": "(iv) Cases: e.g. Detroit and Youngstown (USA), Leipzig and East German cities (Stadtumbau Ost), Ruhr cities, Japan''s rural towns, rural Bhutan villages/ gungtong", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 30,
    3240, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Urban Planning", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2019-case1', 3, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 18.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 7.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
The Department of Human Settlement under the Ministry of Works and Human Settlement has identified an area of 200 acres under the Mongar Dzongkhag Throm, of which 15% is already developed. Of the 200 acres, 50 acres are owned by the Government. You have been hired as an urban planner to prepare a Local Area Plan for the identified area. The planning tools or techniques at your disposal are Land Pooling and Land Acquisition.

Q1. Define land pooling and explain the processes involved in applying land pooling as per the Land Pooling and Readjustment Regulation 2018. Use a flow chart if required. (20 marks)', 'Land pooling (land readjustment) is a planning tool in which the owners of many small, irregular plots in an area pool their land; the authority replans the whole area, each owner contributes a share of his or her land (the contribution ratio) for roads, drains, utilities, open spaces, public facilities and reserve plots, and each owner gets back a smaller but regular, serviced and more valuable plot - without cash compensation and without forced eviction.
Process (in outline; the Regulation 2018 sets the detailed steps):
1. Identification: select the area in line with the structure plan; decide that land pooling is suitable (here: 200 acres, only 15% (30 acres) developed, 50 acres government land that can be pooled too).
2. Surveys and data: cadastral and ownership records (with the National Land Commission), topographic survey, existing buildings and infrastructure, environmental constraints.
3. Consultation: meetings with landowners and residents to explain the scheme, the expected contribution and benefits; obtain the required owner support and agree on principles.
4. Declaration: notify the land pooling area; freeze land transactions and subdivision during the scheme.
5. Planning: prepare the local area plan (land use, road network, plot layout, open spaces, facilities, reserve plots); value land before and after; work out the contribution ratio for each owner; prepare the readjustment (reconfiguration) plan allocating new plots close to the original locations.
6. Public notice and grievance redress: display the draft plan, hear objections and settle disputes; final approval by the competent authority.
7. Implementation: demarcate new plots on the ground; the National Land Commission issues new titles (lagthrams); build roads, drains, water, sewer and power; sell or lease reserve plots to recover costs; monitor and hand over infrastructure to the thromde.
Flow chart: Identify area -> Surveys and records -> Owner consultation -> Declare LP area/ freeze -> Prepare LAP and readjustment plan (valuation, contribution ratio) -> Public notice and objections -> Approval -> Demarcation and new titles -> Infrastructure construction -> Reserve plots sold/ used -> Completion and handover.', null, '[{"point": "Definition: land readjustment - owners pool fragmented plots, area replanned, each owner contributes a share (contribution ratio) for roads, utilities, open space and reserve plots, and receives a smaller reconfigured, serviced plot; no cash compensation", "marks": 4}, {"point": "Preparatory steps: identify area (consistent with structure/ local area plan), surveys (cadastral, topographic, ownership, existing development - here 15% built, 50 acres government land), feasibility and consultation/ consent of landowners, declaration of the land pooling area/ freeze on transactions", "marks": 6}, {"point": "Planning steps: prepare local area plan and readjustment plan, valuation, compute contribution ratio, plot reconfiguration/ allocation, public notice, grievance redress/ objections, approval", "marks": 6}, {"point": "Implementation: demarcation, issue of new lagthrams/ titles (NLCS), infrastructure construction, sale/ use of reserve plots, monitoring; flow chart", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific procedure: an urban planner should check the model answer against the Land Pooling and Readjustment Regulation 2018, the Land Act 2007 and current land rules."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Urban Planning", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2019-case2', 1, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
The Department of Human Settlement under the Ministry of Works and Human Settlement has identified an area of 200 acres under the Mongar Dzongkhag Throm, of which 15% is already developed. Of the 200 acres, 50 acres are owned by the Government. You have been hired as an urban planner to prepare a Local Area Plan for the identified area. The planning tools or techniques at your disposal are Land Pooling and Land Acquisition.

Q2. Define land acquisition and explain the processes involved in applying land acquisition as per the Land Act 2007 and the Land Rules and Regulations 2007. In addition to these, which rules shall be applied in the process? (20 marks)', 'Land acquisition is the compulsory taking of private (registered) land by the Government for a public purpose - such as roads, schools, hospitals or planned urban development - with compensation paid to the owners, either as substitute land or in cash.
Process (in outline, per the Land Act 2007 and Land Rules and Regulations 2007):
1. Proposal: the requiring agency (here the Department of Human Settlement/ Dzongkhag Throm) identifies the land needed and the public purpose, and applies through the proper channel to the National Land Commission.
2. Approval: the Commission examines and approves the acquisition (in principle).
3. Notification: the owners and local authorities are informed of the intended acquisition; owners may raise objections.
4. Joint verification: a team (NLCS, dzongkhag/ throm, gewog, the agency and owners) surveys and demarcates the land and records structures, trees and crops.
5. Valuation and compensation: compensation is assessed - substitute land where available, or cash at the government compensation rates - together with compensation for structures, trees and crops.
6. Payment and transfer: compensation is paid/ substitute land is allotted; the land is transferred to Government land in the thram, and the agency takes possession.
7. Grievance redress: owners can appeal against the compensation decision.
Other rules applied: the Government land compensation rates (Property Assessment and Valuation Agency (PAVA) rates and the Land Compensation Rate issued by the Ministry of Finance), the related rules for valuing structures, trees and crops, and the planning and development control regulations that apply to the throm area.', null, '[{"point": "Definition: compulsory taking of private land by the Government for a public interest purpose, with compensation (substitute land or cash) to owners", "marks": 4}, {"point": "Process: need/ proposal by the agency, approval for acquisition, notification to owners and local authorities, joint verification survey and demarcation with NLCS/ dzongkhag/ gewog, valuation", "marks": 6}, {"point": "Compensation: land substitute or cash at government compensation rates, plus structures/ trees/ crops; agreement, payment, appeal/ grievance; transfer of title (thram) to Government", "marks": 6}, {"point": "Other rules applied: Land Compensation Rate (PAVA rates/ property assessment and valuation rules), and related guidelines - e.g. rules for structures, crops and trees; for a thromde also local area plan/ development control", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 20,
    2160, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific procedure: an urban planner should check the model answer against the Land Pooling and Readjustment Regulation 2018, the Land Act 2007 and current land rules."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Urban Planning", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2019-case2', 2, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 12.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 5.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 3.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II
The Department of Human Settlement under the Ministry of Works and Human Settlement has identified an area of 200 acres under the Mongar Dzongkhag Throm, of which 15% is already developed. Of the 200 acres, 50 acres are owned by the Government. You have been hired as an urban planner to prepare a Local Area Plan for the identified area. The planning tools or techniques at your disposal are Land Pooling and Land Acquisition.

Q3. In your opinion, which of the two tools will be preferred, and why? Justify. (10 marks)', 'Land pooling is preferred for this Local Area Plan. Reasons: 85% (170 acres) of the area is still undeveloped, so plots can be reconfigured without large demolition; acquiring most of the 150 acres of private land would need a very large compensation budget that the Government may not have; with land pooling, owners keep land in the same area and share the increase in land value from the new roads and services, so it is fairer and causes less displacement, conflict and court cases; the contributed land provides roads, drains, open spaces, public facilities and reserve plots whose sale helps pay for infrastructure; and it is the approach used successfully in Thimphu''s local area plans. The 50 acres of government land can be pooled to provide public facilities and reduce owners'' contributions. Land acquisition should be kept for specific needs - for example a major public facility or arterial road, or where owners in a small part refuse to join - so in practice a combination, led by land pooling, works best.', null, '[{"point": "Choice clearly stated (land pooling preferred for this area)", "marks": 2}, {"point": "Justification: 85% undeveloped/ fragmented private land, cost - no large compensation budget, owners stay and share benefits/ betterment, equity, less conflict and displacement, infrastructure and reserve plots financed, faster", "marks": 6}, {"point": "Limits/ combination: acquisition for specific public facilities or holdouts; 50 acres government land included; capacity and consensus needed", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Bhutan-specific procedure: an urban planner should check the model answer against the Land Pooling and Readjustment Regulation 2018, the Land Act 2007 and current land rules."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "source": {"title": "BCSE 2019 Main Examination, Technical Paper III, Urban Planning", "year": 2019, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2019-case2', 3, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2019 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In an urban road hierarchy, the street that mainly gathers traffic from local streets and carries it to the arterial roads is the', null, 'Collector streets link local (access) streets with arterial roads.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Service lane', false, 1), ('B', 'Collector street', true, 2), ('C', 'Cul-de-sac', false, 3), ('D', 'Expressway', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Compared with a local area plan, a national spatial plan mainly', null, 'A national spatial plan is strategic and long term; plot-level detail belongs to local area plans.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Replaces all town plans', false, 1), ('B', 'Fixes the boundaries and uses of individual plots', false, 2), ('C', 'Sets a broad, long-term framework for settlements, land use and infrastructure across the country', true, 3), ('D', 'Gives building designs for each zone', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Polluting industries in a town are best located', null, 'Downwind (leeward) of housing, the prevailing wind carries smoke away from homes; transport access serves the industry.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Next to schools and hospitals', false, 1), ('B', 'On the windward side of residential areas', false, 2), ('C', 'On the leeward side of residential areas, with good transport access', true, 3), ('D', 'In the town centre close to shops', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A green buffer (green belt) between an industrial estate and a residential area is provided mainly to', null, 'A buffer separates incompatible uses and reduces nuisance and risk.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Provide extra parking for the industries', false, 1), ('B', 'Reduce noise, air pollution and hazard risk for residents', true, 2), ('C', 'Allow the industries to expand into it later', false, 3), ('D', 'Increase the floor area ratio of the houses', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Zoning that fixes the maximum number of dwelling units or persons per hectare in an area is called', null, 'Density zoning controls the number of dwellings or persons per unit area.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Density zoning', true, 1), ('B', 'Use zoning', false, 2), ('C', 'Height zoning', false, 3), ('D', 'Overlay zoning', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When an urban area has reached an advanced state of decay, the drastic treatment of clearing it and rebuilding it to a new plan is called', null, 'Redevelopment (clearance and rebuilding) is the drastic form of urban renewal; rehabilitation and conservation are milder.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Conservation', false, 1), ('B', 'Redevelopment', true, 2), ('C', 'Rehabilitation', false, 3), ('D', 'Infill development', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A main disadvantage of one-way streets is that', null, 'One-way systems raise capacity and reduce conflicts, but some vehicles travel extra distance.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Traffic signals cannot be coordinated', false, 1), ('B', 'Conflicts at junctions increase', false, 2), ('C', 'Road capacity decreases', false, 3), ('D', 'Some trips become longer because vehicles must go round the block', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Transfer of development rights (TDR) allows', null, 'TDR moves development potential from protected ''sending'' areas to ''receiving'' areas where growth is wanted.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Two owners to exchange plots of equal size', false, 1), ('B', 'A landowner whose development is restricted (e.g. heritage or green area) to sell unused development rights for use in a designated receiving area', true, 2), ('C', 'The government to take land without compensation', false, 3), ('D', 'A builder to exceed all height limits anywhere', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'An urban growth boundary is', null, 'A growth boundary separates land for urban growth from rural/ natural land to contain sprawl.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2019, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The edge of the central business district', false, 1), ('B', 'The boundary between two land pooling schemes', false, 2), ('C', 'A line beyond which urban development is not permitted, used to contain sprawl', true, 3), ('D', 'The legal boundary of a municipality', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N9';
commit;

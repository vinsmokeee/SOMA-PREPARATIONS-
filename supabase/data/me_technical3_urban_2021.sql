-- ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'urban-planning', 'Urban Planning' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'urban-planning') is null then raise exception 'unknown specialisation urban-planning'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which statement best describes the current urbanization and urban problems?', null, 'Conventional urban management answers new problems by building more infrastructure or adding staff (smart cities use data instead). The others are false: cities differ, the UN projects about 68% urban by 2050 with growth mainly in Asia and Africa, and smart sensors can locate leaks.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Urban Planning", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'To solve emerging urban issues, the existing urban management method focuses on the construction of new infrastructure or adding resources like manpower.', true, 1), ('B', 'The urban population ratio will reach 70 percent by 2050 and explosive urban population growth is expected in European countries.', false, 2), ('C', 'Every major city is similar to each other and faces the same urban problems.', false, 3), ('D', 'Smart cities cannot collect information on water & sewerage leakage points due to its complex system.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Urban planning emerged as a scholarly discipline in the 1900s and the first academic program was offered at', null, 'The University of Liverpool started the first planning course (Department of Civic Design) in 1909.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Urban Planning", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'University of Birmingham', false, 1), ('B', 'Harvard University', false, 2), ('C', 'Massachusetts Institute of Technology', false, 3), ('D', 'University of Liverpool', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The normative ethical theory acting to promote the best outcome or ‘the greatest good for the greatest number’ is', null, 'Utilitarianism (Bentham, Mill) judges actions by their outcomes: the greatest good for the greatest number.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Urban Planning", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Utilitarianism', true, 1), ('B', 'Virtue ethics', false, 2), ('C', 'None of the above', false, 3), ('D', 'Deontology', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ‘McMillan Plan’ redesigning the monumental core of Washington, D.C. is the product of which of the following?', null, 'The McMillan Plan (1901-02, Burnham, McKim, Olmsted Jr.) was a City Beautiful plan for the National Mall.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Urban Planning", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Garden City movement', false, 1), ('B', 'Broadacre City', false, 2), ('C', 'City Beautiful movement', true, 3), ('D', 'Radiant City', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which is NOT a design element of Clarence Perry’s Neighbourhood Unit?', null, 'Perry''s neighbourhood unit has a central school, arterials on the edge and curving internal streets; a 5% low-income housing share is not one of its elements.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Urban Planning", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Central placement of the school.', false, 1), ('B', 'Keep 5% of the neighbourhood area for low income housing.', true, 2), ('C', 'Use curvilinear street design for internal roads.', false, 3), ('D', 'Place arterial streets along the perimeter.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Jane Jacobs work on ‘The Death and Life of Great American Cities’ is about', null, 'Jacobs (1961) explains how cities really work, grow and decline, criticising modernist planning.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Urban Planning", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'how cities function, evolve and fail.', true, 1), ('B', 'how to rejuvenate old derelict places.', false, 2), ('C', 'how cities fail to boost the economic interest of the Americans.', false, 3), ('D', 'how to beautify American cities.', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is not a map projection, the method of representing the spherical/curved surface on a flat plane?', null, 'WGS 1984 is a geodetic datum/ coordinate system, not a map projection.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Urban Planning", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Space Oblique Mercator', false, 1), ('B', 'Lambert Conformal Conic', false, 2), ('C', 'WGS 1984', true, 3), ('D', 'Robinson projection', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Map depicting all legal land objects based on a survey of the boundaries of land parcel is', null, 'A cadastral map shows surveyed land parcel boundaries and ownership.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Urban Planning", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cadastral map', true, 1), ('B', 'Topographic map', false, 2), ('C', 'Thematic map', false, 3), ('D', 'Physical map', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'If a straight road measures ½ km on ground, what would be the distance on a map of scale 1:50,000?', null, '0.5 km = 50,000 cm; 50,000 / 50,000 = 1 cm.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Urban Planning", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1 cm', true, 1), ('B', '2 cm', false, 2), ('C', '5 cm', false, 3), ('D', '1 mm', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the plinth area of a TWO storied residential building measuring 10m x 10m on a 10 decimal plot?', null, 'Plinth area is the built-up area at plinth (ground floor) level: 10 m x 10 m = 100 m². The number of floors and the plot size do not change it.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Urban Planning", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above', false, 1), ('B', '200 sqm', false, 2), ('C', '10 sqm', false, 3), ('D', '100 sqm', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The figure below illustrates the _____________________ of urban land use theory.', null, 'Several separate centres (CBD, outlying business district, suburbs, industrial areas) = Harris and Ullman''s Multiple Nuclei Model.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Urban Planning", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), '/papers/me/tech3-urban-2021-land-use-model.png')
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Concentric Zone Model', false, 1), ('B', 'Hoyt Model', false, 2), ('C', 'Multiple Nuclei Model', true, 3), ('D', 'Central Place Theory', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on urban land use models.

a) What are the five zones of the ''Concentric Zone Model'' proposed by Ernest Burgess? (2.5 marks)', 'a) Burgess (1925, Chicago) described five concentric rings: (1) the Central Business District at the centre; (2) the zone in transition - mixed light industry and run-down housing where new migrants first settle; (3) the zone of working-class (workingmen''s) homes; (4) the residential zone of better-quality, middle-class housing; and (5) the commuter zone of suburbs and satellite settlements.', null, '[{"point": "Five zones (0.5 each): 1 Central Business District (CBD); 2 zone in transition (light industry, deteriorating housing, new migrants); 3 zone of working-class homes; 4 residential zone (better-off/ middle-class housing); 5 commuter zone", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Urban Planning", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2021-s1', 1, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'S1a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S1a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on urban land use models.

b) Which urban land use model would best explain the growth of urban centres in Bhutan? Elaborate on your choice of the alternate land use model. (2.5 marks)', 'b) The Multiple Nuclei Model of Harris and Ullman fits Bhutan best. Bhutanese towns lie in narrow river valleys and on steep slopes, so they cannot spread evenly in rings. They grow as several separate centres along the river and the highway - for example Thimphu has its core area and nodes such as Babesa, Olakha, Changzamtog, Motithang and Dechencholing, each with its own shops and services, plus institutional and industrial areas. Growth is shaped by topography, roads and government decisions (offices, schools, land pooling schemes) rather than by distance from one CBD, which also gives a linear or ribbon form along the valley.', null, '[{"point": "A reasoned choice: e.g. Multiple Nuclei Model (Harris and Ullman) - towns in narrow valleys grow as several centres (core, satellite nodes, industrial/ institutional areas) linked along the river and highway, not as rings; mention topography and linear/ ribbon growth; an argued alternative (e.g. sector model along roads) also earns marks", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Urban Planning", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2021-s1', 2, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'S1b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S1b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S1b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S1b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Kevin Lynch''s ''The Image of the City''.

a) List the five physical elements elaborated by Kevin Lynch that contribute to the mental image of a city. (2.5 marks)', 'a) Lynch (1960) found that people form a mental image of a city from five elements: paths (streets, walkways along which people move), edges (linear boundaries such as rivers, walls or highways), districts (areas with a recognisable common character), nodes (strategic points such as junctions and squares where people gather) and landmarks (distinctive reference objects seen from a distance).', null, '[{"point": "Paths, edges, districts, nodes and landmarks (0.5 each)", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Urban Planning", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2021-s2', 1, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'S2a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S2a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2a';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on Kevin Lynch''s ''The Image of the City''.

b) Using the elements put forth by Kevin Lynch, identify the various elements with regard to Thimphu City. (2.5 marks)', 'b) Thimphu: paths - Norzin Lam, Chang Lam, the Thimphu Expressway and the riverside walkways; edges - the Wang Chhu river and the forested ridges that enclose the valley (the Expressway also acts as an edge); districts - the core commercial area, the Dzong precinct, Motithang, Changzamtog and Babesa; nodes - the Clock Tower Square, the traffic circle on Norzin Lam and the Centenary Farmers'' Market area; landmarks - Tashichho Dzong, the Buddha Dordenma statue at Kuensel Phodrang, the National Memorial Chorten and Changangkha Lhakhang.', null, '[{"point": "One correct Thimphu example for each element (0.5 each): paths - Norzin Lam, the Expressway, Chang Lam; edges - Wang Chhu river, forested ridges; districts - core area/ city centre, Motithang, Changzamtog, Dzong precinct; nodes - Clock Tower Square, the Norzin Lam traffic circle, Centenary Farmers'' Market; landmarks - Tashichho Dzong, Buddha Dordenma, National Memorial Chorten, Changangkha Lhakhang", "marks": 2.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2.5,
    270, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Urban Planning", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2021-s2', 2, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'S2b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S2b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.5, 1 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S2b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S2b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on urbanisation in Bhutan.

a) What is urbanisation? (1 mark)', 'a) Urbanisation is the increase in the proportion of a country''s population living in urban areas, and the related growth of towns, through rural-urban migration, natural increase and the reclassification of rural areas as urban. It goes with a shift from farm to non-farm jobs and urban ways of life.', null, '[{"point": "Increase in the share of a population living in urban areas (and the growth of towns) through rural-urban migration, natural increase and reclassification, with a shift to non-farm jobs and urban ways of life", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Urban Planning", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2021-s3', 1, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'S3a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S3a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on urbanisation in Bhutan.

b) List down four factors responsible for urban growth in western Bhutan. (2 marks)', 'b) Thimphu is the capital, with government ministries, head offices and most institutions; jobs in business, services and construction are concentrated there; Phuentsholing and Pasakha are the main trade, border and industrial gateway; Paro has the international airport and tourism; western towns have better schools, colleges, hospitals and services; and better road and infrastructure connectivity attracts people and investment.', null, '[{"point": "Any four (0.5 each): capital city and government/ head offices in Thimphu; jobs in business, services, construction; trade and industry in Phuentsholing/ Pasakha (border gateway); international airport and tourism in Paro; better schools, colleges, hospitals and services; better road connectivity and infrastructure; private sector concentration", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Urban Planning", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2021-s3', 2, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'S3b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S3b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on urbanisation in Bhutan.

c) Should Bhutanese planners encourage or temper urban growth? Elaborate on your choice. (2 marks)', 'c) Planners should guide growth rather than simply encourage or stop it. Urban growth brings jobs, efficient services and economic growth, so it should be encouraged in a planned, compact way - especially in regional centres and smaller towns (balanced regional development) to reduce pressure on Thimphu. At the same time unplanned growth in Thimphu must be tempered, because it causes congestion, housing shortages, high land prices, building on steep and hazardous slopes, loss of farmland and empty rural villages (gungtong). Good planning, land pooling and services in other towns can balance both.', null, '[{"point": "A reasoned stand: e.g. manage/ guide growth - encourage planned, compact growth in designated towns and regional centres (balanced regional development) while tempering unplanned growth in Thimphu; justify with jobs/ efficiency vs congestion, land, environment, rural depopulation", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 2,
    216, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Urban Planning", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2021-s3', 3, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'S3c', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S3c' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 0.5, 2 from me_q where key = 'S3c';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S3c';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on walkability.

a) Define walkability. (1 mark)', 'a) Walkability is how friendly an area is to walking - the degree to which safe, continuous, comfortable and attractive pedestrian routes connect people to the places they need to reach, such as shops, schools, offices and bus stops, within a short walk.', null, '[{"point": "How friendly an area is to walking: safe, continuous, comfortable and attractive pedestrian routes with daily destinations within walking distance", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    108, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Urban Planning", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2021-s4', 1, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'S4a', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S4a' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 1.0, 1 from me_q where key = 'S4a';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Answer the following on walkability.

b) List down four strategies to improve the walkability of Thimphu Thromde. (4 marks)', 'b) (1) Build continuous, wide and level footpaths with kerb ramps, and keep them free of parked cars, shop goods and other encroachments, so that everyone, including wheelchair users and the elderly, can walk safely. (2) Make crossings safe with zebra crossings, raised tables, refuges and lower speed limits (traffic calming) in the core area. (3) Create pedestrian-priority or car-free streets and plazas in the city centre, at least at set times, and improve public transport so fewer people need cars. (4) Plan compact, mixed-use neighbourhoods so daily needs are within a 5-10 minute walk, and add stairways and short-cut paths that link roads on the steep slopes. Also: shade trees, lighting, benches, covered walkways and clear signs for comfort and safety.', null, '[{"point": "Any four (1 each, with a brief explanation): continuous, wide, level footpaths with ramps (universal access); safe crossings, traffic calming, lower speeds; pedestrian-only streets/ zones (e.g. Norzin Lam at set times); mixed-use, compact neighbourhoods with services within 5-10 minutes; shade trees, street lighting, seating, shelters; stairways/ shortcuts linking terraces on slopes; removing encroachment and parked cars from footpaths; covered walkways for rain/ snow; wayfinding signs", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 4,
    432, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Urban Planning", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2021-s4', 2, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'S4b', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'S4b' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 2.5, 1 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4b';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 0.5, 3 from me_q where key = 'S4b';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I: Thimphu Thromde
Thimphu, the capital city of Bhutan, must rise to the challenges and opportunities of the 21st century digital age. You, as the chief planner hired to revamp the current city plan, must pave the way forward to envision a new city model. Using the principles of ''Smart City Planning'', elaborate on the proposal to make Thimphu a smart city for its 100,000 plus residents. (The map shows the Thimphu Thromde boundary; source: Thimphu Structure Plan, DHS.)

a) Analysis: (i) study of the existing situation; (ii) identification of issues; (iii) opportunities and constraints. (15 marks)', '(i) Existing situation: Thimphu is a long, narrow city stretched along the Wang Chhu valley from Simtokha and Babesa in the south to Dechencholing and Pangri Zampa in the north (as the map shows), with a dense core area around Norzin Lam and neighbourhoods such as Motithang, Changangkha, Changzamtog, Olakha, Langjophakha and Taba spreading up the slopes. It has over 100,000 residents and grows through rural-urban migration. The Expressway and the river form a linear spine; land is scarce and steep; services include piped water, a sewerage network in parts, city buses and taxis; and mobile and internet coverage is good, with some online government services.
(ii) Issues: traffic congestion and shortage of parking in the core; limited, infrequent public transport; housing shortages and high rents; seasonal water shortages and leaks; solid waste collection and disposal problems; drainage and flash flooding; dust and vehicle air pollution; development creeping up hazardous slopes; youth unemployment; earthquake and landslide risk; and data that is scattered across agencies, so decisions are slow and services are not integrated.
(iii) Opportunities: strong national push for digital services, good mobile and fibre coverage, a young and educated population, clean hydropower for electric transport, a linear city form that suits a public transport corridor, and the revision of the structure plan. Constraints: steep topography and little flat land, high costs and limited funds, limited technical skills, data privacy and cyber-security risks, a digital divide for elderly and low-income residents, and seismic risk.', null, '[{"point": "(i) Existing situation: long, narrow Wang Chhu valley city from Babesa/ Simtokha to Dechencholing (map), core area and satellite neighbourhoods, over 100,000 people, rapid migration, steep slopes, Expressway as spine, land use, services, existing digital base (mobile/ internet coverage, e-services)", "marks": 5}, {"point": "(ii) Issues: traffic congestion and parking, weak public transport, housing shortage/ high rents, water supply shortages, solid waste, drainage/ flooding, air quality, sprawl up slopes, unemployment, disaster risk, fragmented data across agencies, limited e-governance", "marks": 5}, {"point": "(iii) Opportunities (national digital drive/ digital ID, good mobile coverage, young educated population, hydropower/ clean energy, compact linear form for transit, structure plan revision) and constraints (topography, limited land, cost and funding, technical capacity, data privacy/ cyber security, digital divide, seismic risk)", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Urban Planning", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2021-case1', 1, null, null, (select id from public.specialisations where code = 'urban-planning'), '/papers/me/tech3-urban-2021-thimphu-map.png')
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I: Thimphu Thromde
Thimphu, the capital city of Bhutan, must rise to the challenges and opportunities of the 21st century digital age. You, as the chief planner hired to revamp the current city plan, must pave the way forward to envision a new city model. Using the principles of ''Smart City Planning'', elaborate on the proposal to make Thimphu a smart city for its 100,000 plus residents. (The map shows the Thimphu Thromde boundary; source: Thimphu Structure Plan, DHS.)

b) Goal setting: (i) visioning or theme; (ii) planning principles to be adopted. (10 marks)', '(i) Vision, prepared with residents, the Thromde, ministries and the private sector: "Thimphu - a smart, green and happy capital where technology serves people and Gross National Happiness." The theme is people first: technology is a tool to make the city liveable, efficient and resilient, not an end in itself.
(ii) Planning principles: citizen-centred and inclusive services that reach everyone (no digital divide); integrated, data-driven management - one shared city data platform used by all agencies; sustainable, low-carbon development using clean hydropower; resilience to earthquakes, floods and landslides through early warning; efficient infrastructure and mobility; compact, mixed-use and walkable growth along the valley spine; open, transparent and participatory e-governance; privacy and cyber security by design; phased, affordable projects with clear maintenance plans; and protecting Bhutanese culture, architecture and the natural setting.', null, '[{"point": "(i) A clear vision/ theme developed with citizens and agencies, e.g. ''A smart, green and happy capital: technology serving GNH and its people''", "marks": 3}, {"point": "(ii) Principles: citizen-centred and inclusive (GNH), data-driven integrated management, sustainable/ low-carbon, resilient, efficient infrastructure and mobility, compact and walkable growth, open and transparent governance (e-governance), privacy and security by design, phased and affordable, protect culture and environment", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Urban Planning", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2021-case1', 2, null, null, (select id from public.specialisations where code = 'urban-planning'), '/papers/me/tech3-urban-2021-thimphu-map.png')
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE I: Thimphu Thromde
Thimphu, the capital city of Bhutan, must rise to the challenges and opportunities of the 21st century digital age. You, as the chief planner hired to revamp the current city plan, must pave the way forward to envision a new city model. Using the principles of ''Smart City Planning'', elaborate on the proposal to make Thimphu a smart city for its 100,000 plus residents. (The map shows the Thimphu Thromde boundary; source: Thimphu Structure Plan, DHS.)

c) Plan proposals: lay out at least five strategies and use sketches to illustrate your ideas. (25 marks)', '(1) Smart mobility: a high-quality electric bus (or bus rapid transit) corridor along the valley from Babesa to Dechencholing with feeder buses to the slopes; real-time bus information through an app and stop displays; cashless fares; smart parking with sensors and dynamic pricing in the core; adaptive traffic signals; and continuous footpaths and cycle lanes. Sketch: the valley map with the transit spine and nodes, and a street section with a bus lane, cycle lane and shaded footpath.
(2) Smart water and energy: smart water meters, district metering and pressure sensors to find leaks and cut losses; real-time monitoring of reservoirs and treatment plants; LED street lights with sensors; and a smart grid with rooftop solar where suitable.
(3) Smart waste management: sensor-fitted bins that report when full, GPS-tracked trucks on optimised routes, waste segregation at source supported by an app, and recycling and composting centres.
(4) Integrated city operations centre and e-governance: one data platform joining traffic, utilities, CCTV and emergency services; GIS-based land and building records; online building permits, tax and service payments; and a citizen app for complaints and feedback, with open data and strong data protection. Sketch: a diagram of sensors and agencies feeding one platform.
(5) Smart environment and resilience: air quality and noise sensors; rain gauges and river-level sensors with flood and landslide early warning; earthquake-safe building checks; and emergency alert messages.
(6) Smart land use and housing: compact, mixed-use, transit-oriented nodes along the spine, affordable housing near transit, protecting slopes and green areas, using GIS and 3D models to test plans.
(7) Smart people: digital literacy programmes, public Wi-Fi in public spaces and help desks so elderly and low-income residents are included.
Implementation: phase pilots first (e.g. core area), partner with the private sector and development partners, train Thromde staff, set maintenance budgets and monitor indicators such as travel time, water losses and citizen satisfaction.', null, '[{"point": "At least five smart-city strategies explained (about 4 marks each), e.g.: smart mobility (bus rapid transit/ e-buses along the valley spine, real-time bus information, smart parking, adaptive traffic signals, walking/ cycling); smart utilities (water metering and leak detection, smart grid/ street lights); smart waste (sensor bins, route optimisation, recycling); integrated city operations/ data platform and e-governance (online permits, GIS land records, citizen app/ feedback); smart environment and disaster resilience (air quality sensors, flood and landslide early warning, CCTV/ emergency response); smart housing/ land use (compact transit-oriented nodes, digital building permits); digital literacy and inclusion", "marks": 20}, {"point": "Sketches: e.g. linear transit corridor with nodes on the valley map, street section with bus lane, sensors and footpath, city data platform diagram; plus phasing/ funding/ capacity notes", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Urban Planning", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2021-case1', 3, null, null, (select id from public.specialisations where code = 'urban-planning'), '/papers/me/tech3-urban-2021-thimphu-map.png')
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 15.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 6.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II: Lhuentse Town
Lhuentse Dzongkhag, renowned as the ancestral home of the Wangchuck Dynasty, is located in the eastern part of Bhutan. Though urbanisation in Bhutan is picking up rapidly, Lhuentse Town is witnessing sluggish urban growth. You are hired to make Lhuentse Town, the administrative capital of Lhuentse Dzongkhag, a model small town to promote regional development and curb the current east-west migration trend. Your proposal should be based on the locational advantage and potential of the place, taking into consideration the topographic constraints and other ground realities. (The map shows the town area; source: Lhuentse Structure Plan, DHS.)

a) Analysis: (i) study of the existing situation; (ii) identification of issues; (iii) opportunities and constraints. (15 marks)', '(i) Existing situation: Lhuentse town is the small administrative headquarters of Lhuentse Dzongkhag in north-eastern Bhutan, reached by the national highway from Mongar along the Kurichhu valley. The map shows a scattered town on steep slopes: the Dzong on a ridge with the District Court, NHDCL colonies (old and new), the primary school and the Royal Guest House above it; Phalling town (the small commercial area) on the slope to the east; the higher secondary school, the BPC office and the district hospital in the south towards the road to Dungkar; and a large unsurveyed forest occupying the central area. The economy is mainly government employment, small shops, farming and traditional textile weaving.
(ii) Issues: very slow growth and out-migration of young people to western towns; few jobs and little private sector; a small market and weak demand; steep, landslide-prone slopes and little flat land; a scattered, disconnected settlement with long walking distances between the Dzong, Phalling town, schools and hospital; remoteness and long travel times; limited water, drainage, waste and recreation facilities; and limited tourist facilities.
(iii) Opportunities: the national heritage value as the ancestral home of the Wangchuck dynasty (Dungkar) and its lhakhangs and the Dzong - pilgrimage and cultural tourism; famous kishuthara weaving (e.g. Khoma); the Kurichhu river and scenic landscape for eco-tourism; agriculture and horticulture products; and a role as a service centre for surrounding gewogs. Constraints: steep topography, landslide and seismic risk, land in unsurveyed forest and tenure questions, a small population base, distance from markets and limited funding.', null, '[{"point": "(i) Existing situation (from the map and context): small dzongkhag headquarters on steep terrain above the Kurichhu; Dzong, district court, NHDCL colonies, primary school, Royal Guest House on the upper area; Phalling town; higher secondary school and district hospital to the south; national highway to Mongar and road to Dungkar; large unsurveyed forest in the middle; mostly government employees, small trade, farming, weaving", "marks": 5}, {"point": "(ii) Issues: sluggish growth and out-migration to the west, few jobs/ private sector, small market, steep slopes and landslides, scattered settlement, limited flat land (forest), remoteness and long travel, weak services/ infrastructure, housing shortage or vacancy, limited tourism facilities", "marks": 5}, {"point": "(iii) Opportunities: ancestral home of the Wangchuck dynasty (Dungkar) and heritage/ pilgrimage tourism, Dzong, textile weaving (kishuthara), Kurichhu river, agriculture and horticulture, regional centre role, scenic landscape; constraints: topography, landslides/ seismic risk, unsurveyed forest/ land tenure, small population, distance and road access, limited funds", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Urban Planning", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2021-case2', 1, null, null, (select id from public.specialisations where code = 'urban-planning'), '/papers/me/tech3-urban-2021-lhuentse-map.png')
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE II: Lhuentse Town
Lhuentse Dzongkhag, renowned as the ancestral home of the Wangchuck Dynasty, is located in the eastern part of Bhutan. Though urbanisation in Bhutan is picking up rapidly, Lhuentse Town is witnessing sluggish urban growth. You are hired to make Lhuentse Town, the administrative capital of Lhuentse Dzongkhag, a model small town to promote regional development and curb the current east-west migration trend. Your proposal should be based on the locational advantage and potential of the place, taking into consideration the topographic constraints and other ground realities. (The map shows the town area; source: Lhuentse Structure Plan, DHS.)

b) Goal setting: (i) visioning or theme; (ii) planning principles to be adopted. (10 marks)', '(i) Vision, agreed with residents, the Dzongkhag administration, gewog leaders, businesses and youth: "Lhuentse - a vibrant heritage town and service hub for the north-east, where people find good jobs, services and a high quality of life close to home." Theme: heritage, weaving and nature-based growth.
(ii) Principles: balanced regional development - make Lhuentse a growth centre that serves its region; local economic development and jobs as the first goal; protect and celebrate heritage and cultural identity; build with the terrain - avoid hazardous slopes and minimise cut and fill; a compact, well-connected town that links its scattered parts; good-quality services (education, health, recreation, internet) so people want to stay; protect forests, rivers and farmland; community participation; and realistic, phased implementation within the available budget.', null, '[{"point": "(i) Vision/ theme developed with residents, dzongkhag, gewogs and business, e.g. ''Lhuentse - a vibrant heritage town and service hub for the north-east''", "marks": 3}, {"point": "(ii) Principles: balanced regional development/ growth centre, local economic development and jobs, heritage and cultural identity, sensitive development on slopes (minimal cut and fill, hazard avoidance), compact and connected town, quality services to attract people, environmental protection, community participation, phased/ realistic implementation", "marks": 7}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Urban Planning", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2021-case2', 2, null, null, (select id from public.specialisations where code = 'urban-planning'), '/papers/me/tech3-urban-2021-lhuentse-map.png')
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
  values ('ME', 'passage', 'CASE II: Lhuentse Town
Lhuentse Dzongkhag, renowned as the ancestral home of the Wangchuck Dynasty, is located in the eastern part of Bhutan. Though urbanisation in Bhutan is picking up rapidly, Lhuentse Town is witnessing sluggish urban growth. You are hired to make Lhuentse Town, the administrative capital of Lhuentse Dzongkhag, a model small town to promote regional development and curb the current east-west migration trend. Your proposal should be based on the locational advantage and potential of the place, taking into consideration the topographic constraints and other ground realities. (The map shows the town area; source: Lhuentse Structure Plan, DHS.)

c) Plan proposals: use sketches to illustrate your ideas. (25 marks)', '(1) Land use and structure: consolidate a compact town core around Phalling town and the Dzong area with mixed-use buildings (shops below, homes above), a small town square and market; keep the hazardous slopes and the central forest as protected green areas; and reserve suitable gentle land for future housing, institutions and small industry. Sketch: the map with the town core, growth areas and protected forest.
(2) Heritage and tourism: develop a heritage circuit linking the Dzong, Dungkar (the ancestral home of the Wangchuck dynasty), lhakhangs and weaving villages, with a visitor centre, signs, viewpoints, homestays, guides and small hotels; protect the setting of the Dzong with height and design controls.
(3) Local economy and jobs: a textile and weaving centre with a showroom, training and online sales of kishuthara; agro-processing and cold storage for local farm products; space for small workshops; and support for youth and women''s enterprises.
(4) Connectivity: footpaths, stairways and short link roads joining the Dzong, Phalling town, the schools, the hospital and the colonies; a regular town bus or shuttle; improvements to the highway approach; and good mobile and broadband coverage so people can work and study online.
(5) Housing and infrastructure on suitable terrain: land pooling or planned terraces that follow the contours (minimal cut and fill, retaining structures and drainage); affordable rental housing for civil servants and young families; reliable water supply, drainage, sewage and solid waste systems. Sketch: section of stepped terraces on the slope.
(6) Services and public spaces: upgraded schools and the hospital as a regional referral point, a sports ground, park and community hall, and cultural events and festivals that bring life to the town.
(7) Hazard management and environment: avoid landslide zones, plant slopes, protect streams and the Kurichhu, and plan for earthquakes.
Implementation: a phased action plan, incentives for investors (land lease, tax breaks), coordination between the Dzongkhag, central agencies and the private sector, community participation, and monitoring of population, jobs and visitor numbers.', null, '[{"point": "Relevant proposals explained (about 4 marks each, at least five), e.g.: land use/ structure plan consolidating a compact town core around Phalling and the Dzong with mixed use; heritage and tourism circuit (Dzong, Dungkar, lhakhangs, weaving centre) with homestays and visitor facilities; local economy - weaving/ textile centre and market, agro-processing, small industry, youth enterprise; connectivity - link roads, footpaths and stairways between Dzong, town, schools and hospital, bus services, better highway access; housing and infrastructure on suitable terrain (land pooling/ terraced platforms, water, drainage, waste, internet); public spaces and services; hazard management and forest protection; incentives to attract investment and residents", "marks": 20}, {"point": "Sketches: e.g. land use plan on the map, terraced development section, heritage/ tourism circuit; plus phasing and governance notes", "marks": 5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 25,
    2700, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "source": {"title": "BCSE 2021 Main Examination, Technical Paper III, Urban Planning", "year": 2021, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-urban2021-case2', 3, null, null, (select id from public.specialisations where code = 'urban-planning'), '/papers/me/tech3-urban-2021-lhuentse-map.png')
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2021 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 15.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 6.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 4.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A city with a population of 10 million or more is commonly called a', null, 'The UN uses ''megacity'' for urban agglomerations of 10 million or more people.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'megacity', true, 1), ('B', 'garden city', false, 2), ('C', 'satellite town', false, 3), ('D', 'conurbation', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a smart city, the ''Internet of Things'' (IoT) mainly refers to', null, 'IoT sensors (traffic, water, waste, energy) feed real-time data for managing services.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'paper-based records kept in a central office', false, 1), ('B', 'networks of connected sensors and devices that collect and share data', true, 2), ('C', 'free public Wi-Fi only', false, 3), ('D', 'online shopping platforms', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Contour lines on a topographic map normally', null, 'Each contour joins points of one height, so two contours cannot meet except at a vertical or overhanging cliff; close spacing means a steep slope.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'are spaced far apart on steep slopes', false, 1), ('B', 'join points of equal slope', false, 2), ('C', 'do not cross one another, except where an overhanging cliff is shown', true, 3), ('D', 'cross wherever the slope is steep', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a hierarchy of spatial plans, the plan that gives the most detailed, plot-level guidance (roads, plots, uses) is the', null, 'Plans become more detailed and shorter-term from national to regional, structure and local level.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N4', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'regional plan', false, 1), ('B', 'structure plan', false, 2), ('C', 'local area (detailed) plan', true, 3), ('D', 'national spatial plan', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The right of way (ROW) of a road is', null, 'Buildings are kept out of the ROW so the road can be built, serviced and widened.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N5', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'the width of the carriageway only', false, 1), ('B', 'the priority given to vehicles at a junction', false, 2), ('C', 'the distance between two road junctions', false, 3), ('D', 'the total strip of land reserved for the road, including carriageway, shoulders, drains, footpaths and future widening', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The main purpose of a riparian (river) buffer in a town is to', null, 'Keeping a vegetated strip free of buildings along water bodies protects people and the river.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N6', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'widen the road along the river', false, 1), ('B', 'reduce flood damage and erosion, filter runoff and protect river habitats', true, 2), ('C', 'provide extra building plots', false, 3), ('D', 'increase the speed of river flow', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A town of 24,000 people covers 8 km². Its gross population density is', null, '24,000 / 8 = 3,000 persons per km².', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N7', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '192,000 persons/km²', false, 1), ('B', '30,000 persons/km²', false, 2), ('C', '300 persons/km²', false, 3), ('D', '3,000 persons/km²', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '''Rent control'' in housing policy means', null, 'It protects tenants but, if too strict, can reduce the supply and upkeep of rental housing.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N8', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'legal limits on the rent, or on rent increases, that a landlord may charge', true, 1), ('B', 'government building all houses', false, 2), ('C', 'a tax on house owners', false, 3), ('D', 'a ban on renting houses', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In land pooling (land readjustment), landowners normally', null, 'Owners give a share of land; the scheme provides infrastructure and the returned plots are worth more.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N9', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'receive larger plots than they had', false, 1), ('B', 'lose their land without any return', false, 2), ('C', 'contribute part of their land for roads and services and get back smaller, regular, serviced plots', true, 3), ('D', 'sell all their land to the government at market price', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A parking area has 30 car spaces, each 2.5 m x 5 m. The area of the parking spaces alone is', null, '2.5 x 5 = 12.5 m² per space; 12.5 x 30 = 375 m² (aisles are extra).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N10', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '150 m²', false, 1), ('B', '375 m²', true, 2), ('C', '750 m²', false, 3), ('D', '250 m²', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Keeping polluting factories out of residential areas by law is an example of', null, 'Zoning separates incompatible uses to protect health and amenity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N11', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'land pooling', false, 1), ('B', 'land use zoning', true, 2), ('C', 'gentrification', false, 3), ('D', 'infill development', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Design guidelines that control facade materials, colours and roof forms in a historic town mainly aim to', null, 'Design control keeps new buildings in harmony with the town''s heritage and landscape.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N12', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'lower construction costs', false, 1), ('B', 'allow any building style', false, 2), ('C', 'increase building heights', false, 3), ('D', 'protect its visual character and cultural identity', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '''Universal design'' of buildings and public spaces means', null, 'Ramps, level entrances, accessible toilets and clear signs serve everyone.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N13', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'building only single-storey buildings', false, 1), ('B', 'designing them to be usable by all people, including persons with disabilities and the elderly, without special adaptation', true, 2), ('C', 'using the same design for every building', false, 3), ('D', 'designing only for able-bodied adults', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'To prevent contamination, a septic tank or soak pit should be located', null, 'Distance and position away from (below) water sources stop sewage seeping into drinking water.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'urban-planning'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Urban Planning): BCSE 2021, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'urban-planning'), null)
  returning id
)
insert into me_q select 'N14', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'upstream of the drinking water source', false, 1), ('B', 'next to the well for easy maintenance', false, 2), ('C', 'under the kitchen floor', false, 3), ('D', 'at a safe distance from wells and water sources, and downhill from them', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N14';
commit;

-- ME Paper III (Technical, Library Science): BCSE 2012, batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'library-science', 'Library Science' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'library-science') is null then raise exception 'unknown specialisation library-science'; end if; end $$;
delete from public.paper_blueprint_sections where paper_id = (select id from public.exam_papers where code = 'me-technical-3') and subject_group_id is not distinct from null and specialisation_id is not distinct from (select id from public.specialisations where code = 'library-science');
insert into public.paper_blueprint_sections (paper_id, subject_group_id, specialisation_id, topic_slug, sort_order, title, question_type, question_count, marks_each, answer_any, source) values ((select id from public.exam_papers where code = 'me-technical-3'), null, (select id from public.specialisations where code = 'library-science'), null, 1, 'Section A Part I: Multiple choice questions', 'mcq', 30, 1, null, 'BCSE 2012 Main Examination, Technical Paper III, Library Science');
insert into public.paper_blueprint_sections (paper_id, subject_group_id, specialisation_id, topic_slug, sort_order, title, question_type, question_count, marks_each, answer_any, source) values ((select id from public.exam_papers where code = 'me-technical-3'), null, (select id from public.specialisations where code = 'library-science'), null, 2, 'Section A Part II: Short answer questions', 'short_answer', 4, 5, null, 'BCSE 2012 Main Examination, Technical Paper III, Library Science');
insert into public.paper_blueprint_sections (paper_id, subject_group_id, specialisation_id, topic_slug, sort_order, title, question_type, question_count, marks_each, answer_any, source) values ((select id from public.exam_papers where code = 'me-technical-3'), null, (select id from public.specialisations where code = 'library-science'), null, 3, 'Section B: Case study (answer either Case I or Case II)', 'passage', 2, 50, 1, 'BCSE 2012 Main Examination, Technical Paper III, Library Science');
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'UKMARC is developed on the analogy of', null, 'UKMARC (British Library) was developed in 1969 on the model of the Library of Congress MARC II format, later called USMARC.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'US MARC', true, 1), ('B', 'CCF', false, 2), ('C', 'CANMARC', false, 3), ('D', 'UNIMARC', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Sear''s List of Subject Headings (SLSH) is mainly used for', null, 'Sears List of Subject Headings is a simpler list designed for small and medium-sized (school and public) libraries; large libraries use LCSH.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Small and medium libraries', true, 1), ('B', 'Academic libraries', false, 2), ('C', 'Special libraries', false, 3), ('D', 'College libraries', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The DDC number for Bhutan is', null, 'In DDC Table 2 Bhutan is -5498, so the history of Bhutan is 954.98 (954 = South Asia/ India).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '954', false, 1), ('B', '954.98', true, 2), ('C', '954.96', false, 3), ('D', '954.92', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Online Computer Library Center (OCLC) of Dublin, Ohio, United States, acquired the trademark and copyrights associated with', null, 'OCLC acquired Forest Press, the publisher of the Dewey Decimal Classification, in 1988, and with it the DDC trademarks and copyrights.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'CC', false, 1), ('B', 'LOC', false, 2), ('C', 'DDC', true, 3), ('D', 'UDC', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Resource Description and Access is built on the foundations of', null, 'RDA (2010) was developed as the successor to AACR2 and is built on its foundations, aligned with the FRBR/ FRAD models.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'MARC21', false, 1), ('B', 'AACR2', true, 2), ('C', 'UNIMARC', false, 3), ('D', 'ISBD', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Where should be the publisher''s name in a cataloguing record?', null, 'In the publication area the order is place of publication : publisher''s name, date of publication (e.g. Thimphu : KMT, 2012).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Before the edition statement', false, 1), ('B', 'Before the place of publication', false, 2), ('C', 'After the date of publication', false, 3), ('D', 'Between the place of publication and the date of publication', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is not a part of the MARC record structure?', null, 'A MARC record has a leader, a directory, variable fields with field and record terminators; a check digit belongs to ISBN/ ISSN, not the MARC structure.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Record terminator', false, 1), ('B', 'Check digit', true, 2), ('C', 'Directory', false, 3), ('D', 'Leader', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Phoenix schedules are part of which classification', null, 'Phoenix schedules are completely revised (re-built) schedules in the Dewey Decimal Classification, e.g. 004-006 and 780 Music.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'UDC', false, 1), ('B', 'NLM', false, 2), ('C', 'DDC', true, 3), ('D', 'LOC', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is a client-server protocol for accessing bibliographic databases', null, 'ANSI/NISO Z39.50 is the client-server protocol for searching and retrieving records from remote bibliographic databases.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Z39.2', false, 1), ('B', 'Z39.86', false, 2), ('C', 'Z39.83', false, 3), ('D', 'Z39.50', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'RFID uses tiny microchips in tags to hold and transmit detailed data about the item tagged. RFID stands for', null, 'RFID = Radio Frequency Identification; libraries use it for self-check, security and stock-taking.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Radio Frequency Identification Directory', false, 1), ('B', 'Radio Frequency Inventory', false, 2), ('C', 'Radio Frequency Identity', false, 3), ('D', 'Radio Frequency Identification', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Resource Description and Access (RDA) is a standard for', null, 'RDA is a content standard for cataloguing (resource description and access), the successor of AACR2.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Browsing', false, 1), ('B', 'Searching', false, 2), ('C', 'Cataloguing', true, 3), ('D', 'Classification', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The concept of Selective Dissemination of Information (SDI) was introduced by', null, 'Hans Peter Luhn of IBM proposed Selective Dissemination of Information in 1958.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'S. R. Ranganathan', false, 1), ('B', 'Hans Peter Luhn', true, 2), ('C', 'Derek Austin', false, 3), ('D', 'Edward Housman', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Metadata is structured data about data. According to the National Information Standards Organization, metadata can be divided into 3 categories namely descriptive metadata, structural metadata, and', null, 'NISO divides metadata into descriptive, structural and administrative metadata.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Technical metadata', false, 1), ('B', 'Administrative metadata', true, 2), ('C', 'Business metadata', false, 3), ('D', 'Guide metadata', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The third summary of DDC contains the', null, 'DDC summaries: first = ten main classes, second = hundred divisions, third = thousand sections.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ten sections', false, 1), ('B', 'The Standard Subdivisions', false, 2), ('C', 'Hundred sections', false, 3), ('D', 'Thousand sections', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Accession Number means', null, 'The accession number is a unique serial number given to each item as it is added to a particular library''s stock.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Class number', false, 1), ('B', 'Book Number', false, 2), ('C', 'Unique Number for a book inside a particular library', true, 3), ('D', 'Call Number of a book', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Relative Index is the starting point for practical classification in', null, 'The Relative Index of the DDC brings together aspects of a subject scattered in the schedules and is the usual starting point for classifying.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'M17', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M17' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'DDC', true, 1), ('B', 'LOC', false, 2), ('C', 'UDC', false, 3), ('D', 'NLM', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M17';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Dewey Decimal Classification (DDC) 22nd edition is published by?', null, 'DDC 22 (2003) was published by OCLC (through its Forest Press division).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'CILIP', false, 1), ('B', 'ALA', false, 2), ('C', 'OCLC', true, 3), ('D', 'UNESCO', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'DDC 23rd edition was published in the year', null, 'DDC 23 was published in 2011.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1911', false, 1), ('B', '2011', true, 2), ('C', '1997', false, 3), ('D', '2003', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The DDC number 294.3 is assigned to', null, '294.3 is Buddhism (294.4 Jainism, 294.5 Hinduism; Mahayana Buddhism is 294.392).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Buddhism', true, 1), ('B', 'Hinduism', false, 2), ('C', 'Jainism', false, 3), ('D', 'Mahayana Buddhism', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Dublin Core is a', null, 'Dublin Core is a metadata standard (a set of elements for describing web and digital resources).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Metadata standard', true, 1), ('B', 'Internet Protocol', false, 2), ('C', 'Content management tool', false, 3), ('D', 'E-Library software', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'AACR2 has been succeeded by', null, 'AACR2 has been succeeded by Resource Description and Access (RDA), introduced in 2010 and adopted widely from 2013.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'MARC standards', false, 1), ('B', 'International Standard Bibliographic Description', false, 2), ('C', 'AACR', false, 3), ('D', 'Resource Description and Access', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'MeSH is the name of a', null, 'MeSH (Medical Subject Headings) is the controlled vocabulary (thesaurus) of the US National Library of Medicine.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Controlled vocabulary', true, 1), ('B', 'Medical library', false, 2), ('C', 'Dictionary', false, 3), ('D', 'Library catalogue', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is Trade bibliography?', null, 'A trade bibliography lists books in print or for sale, compiled by or for publishers and booksellers, e.g. Books in Print.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'List of Author Bibliography', false, 1), ('B', 'List of books in print or for sale compiled by a publisher', true, 2), ('C', 'List of Special Bibliography', false, 3), ('D', 'List of books of trade Library', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '"Royal Society for Protection of Nature" is a', null, 'An organisation responsible for a work, such as the Royal Society for Protection of Nature, is a corporate author (corporate body).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Corporate Author', true, 1), ('B', 'Personal Author', false, 2), ('C', 'Pseudonymous Author', false, 3), ('D', 'Periodical publication', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'CIP is the information which is usually put on the verso of the title page of a book. CIP is the data for a work, prepared in advance of publication by the national library of the country where the work is principally published. CIP stands for', null, 'CIP = Cataloguing in Publication.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cataloguing in Print', false, 1), ('B', 'Call Number in Print', false, 2), ('C', 'Classification in Publication', false, 3), ('D', 'Cataloguing in Publication', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which table deals with ''Standard Subdivisions'' in DDC?', null, 'DDC Table 1 is Standard Subdivisions (e.g. -03 dictionaries, -05 serials, -09 history).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Table 3', false, 1), ('B', 'Table 1', true, 2), ('C', 'Table 5', false, 3), ('D', 'Table 7', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Dublin core metadata consists of', null, 'The Dublin Core Metadata Element Set has 15 core elements (title, creator, subject, description, publisher, ... rights).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '16 elements', false, 1), ('B', '14 elements', false, 2), ('C', '15 elements', true, 3), ('D', '13 elements', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Technical section of a library performs mainly two functions, namely classification and', null, 'The technical section mainly classifies and catalogues the documents (technical processing).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bills payment', false, 1), ('B', 'Shelving', false, 2), ('C', 'Cataloguing', true, 3), ('D', 'Accessioning', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Define Inter Library Loan (ILL)? How does ILL work? What are the benefits of ILL?', 'Inter Library Loan (ILL) is a resource-sharing service by which a library obtains, for one of its users, a book or other item (or a copy of a journal article or chapter) that it does not own, by borrowing it from another library.
How it works: (1) a user asks for an item not in the library''s collection; (2) the library checks its own catalogue and then union catalogues or other libraries'' catalogues (e.g. WorldCat, a national union catalogue) to find a library that holds it; (3) the borrowing library sends a request on a standard ILL form, by e-mail or through an ILL system (e.g. OCLC WorldShare ILL, ISO ILL protocol), usually under an agreement or consortium; (4) the lending library sends the item by post/ courier, or a scanned copy for articles (within copyright law); (5) the user is informed, uses the item under the lender''s conditions (period, in-library use only), and the borrowing library returns it and pays any charges.
Benefits: users get access to far more material than one library can hold; libraries save money and shelf space by not buying rarely used items; research and teaching are better supported; national and regional resources are used fully and duplication is avoided; and it builds cooperation and networks between libraries.', null, '[{"point": "Definition: ILL is a service by which a library borrows a book, or obtains a copy of an article, from another library for its own user, when the item is not in its own collection", "marks": 1}, {"point": "How it works: user request -> check own/ union catalogue (e.g. WorldCat) -> request sent to the lending library (form, e-mail, ILL system/ OCLC) -> item or copy sent -> user notified, uses it under the lender''s conditions -> returned; costs/ copyright rules, ILL agreements/ consortia", "marks": 2}, {"point": "Benefits: wider access for users beyond the library''s own stock; saves money and space (resource sharing, no need to buy rarely used items); supports research; better use of national resources and cooperation between libraries", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'library-science'), null)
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
  values ('ME', 'short_answer', 'What is an OPAC? Describe its commonly available features.', 'An OPAC (Online Public Access Catalogue) is the computerised catalogue of a library''s collection that the public can search directly, on computers in the library or over the Internet. It is the user''s module of an integrated library management system (e.g. Koha).
Common features:
1. Searching: simple (one box) and advanced search by author, title, subject, keyword, ISBN/ ISSN, call number, series or publisher; Boolean operators (AND, OR, NOT), truncation and phrase searching; limits by year, language, format or location; browsing of author and subject indexes.
2. Display: brief results lists and full bibliographic records (also in MARC view), with the call number, location (branch, shelf) and availability - whether the copy is on the shelf or on loan and its due date - and links to e-books, full text and other digital resources.
3. User account services: users log in to see their loans and fines, renew items, place holds/ reservations, and suggest purchases.
4. Other services: new-arrival lists, saving, printing, e-mailing or exporting records and citations, and access at any time from anywhere, including on mobile phones.
Modern ("next-generation") OPACs also offer relevance ranking, faceted navigation, spelling suggestions, book cover images, reviews and tags.', null, '[{"point": "OPAC = Online Public Access Catalogue: a computerised catalogue of a library''s collection that users can search directly, on terminals in the library or over the web", "marks": 1}, {"point": "Search features: simple and advanced search by author, title, subject, keyword, ISBN/ ISSN, call number, series; Boolean operators, truncation, limits (year, language, format), browsing indexes", "marks": 1.5}, {"point": "Display/ access features: brief and full records, holdings, location/ call number, availability (on loan, due date), links to e-resources; sorting", "marks": 1}, {"point": "User services: My account (loans, renewals, reservations/ holds), new arrivals, saving/ e-mailing/ exporting records, citation formats, purchase suggestions; web/ mobile access 24x7; next-generation features (faceted search, cover images, reviews, relevance ranking)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'library-science'), null)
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
  values ('ME', 'short_answer', 'Do you think Internet is going to replace traditional libraries in the future? Discuss the impact of Internet on libraries and information centres.', 'In my view the Internet will not replace traditional libraries, but it is changing them greatly. Much information is free on the web, yet it is unorganised, of mixed quality and often temporary, while much scholarly content is behind paywalls that libraries license for their users. Libraries also offer things the Internet cannot: selected and organised collections, print and local (e.g. Bhutanese) material, preservation of heritage, a place to study and meet, help from trained staff, information literacy teaching and equal access for people without devices or connections. Libraries will therefore become hybrid - physical and digital.
Impact of the Internet on libraries and information centres:
Positive: access to e-journals, e-books and online databases, and building of digital libraries and institutional repositories; web OPACs and remote 24x7 access to services; e-mail, chat and social media for reference and promotion; easier resource sharing, ILL and consortia (e.g. shared subscriptions); cooperative cataloguing (copy cataloguing from WorldCat/ LC) and cloud-based library systems; current awareness by e-mail/ RSS.
Challenges: fewer walk-in users and lower print circulation, as users go first to search engines; information overload and misinformation; high licensing costs and copyright issues; need for reliable ICT infrastructure, bandwidth and continuous staff training; digital preservation of born-digital material.
Changed role: the librarian becomes an information navigator, trainer and manager of e-resources, teaching users how to search and evaluate information.', null, '[{"point": "Reasoned view: the Internet will not replace libraries but transform them - libraries provide organised, quality, free/ licensed access, space, preservation, local/ print collections, information literacy and help for those without access", "marks": 1}, {"point": "Positive impacts: e-resources and databases, e-journals, e-books, digital libraries, remote 24x7 access, web OPACs, e-mail/ chat reference, resource sharing and consortia, automation and cloud services, social media promotion", "marks": 2}, {"point": "Challenges/ changes: fall in walk-in use and print circulation, users rely on search engines, information overload and unreliable information, copyright and licensing costs, need for ICT infrastructure and skilled staff; changing roles - librarian as information navigator/ trainer, digital preservation", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'library-science'), null)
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
  values ('ME', 'short_answer', 'Explain the purposes of weeding and inventorying a library collection. How do you weed a general collection and a reference collection?', 'Weeding (deselection) is the planned removal of items from the collection. Its purposes: to remove outdated, inaccurate, superseded, worn-out, duplicate and little-used material, so that the collection stays current, reliable and attractive; to free shelf space; to make good material easier to find; and to show which subjects need new acquisitions.
Inventory (stock verification) is the physical checking of the stock against the library''s records (accession register, catalogue, circulation records). Its purposes: to find missing, lost, misshelved or damaged items; to correct the catalogue and records; to decide on replacement, repair or write-off; to review security; and to account for public property as required by the authorities.
Weeding a general collection: follow a written weeding policy approved by the authority; use criteria such as CREW/ MUSTIE - Misleading or out of date, Ugly (worn), Superseded by a new edition, Trivial, Irrelevant to users'' needs, and obtainable Elsewhere; consider age by subject (fast-changing fields such as computing, medicine or law are weeded after about 3-5 years, literature and history kept longer), circulation data (e.g. not issued for 5 or more years), number of copies and physical condition; consult subject teachers/ staff; then withdraw the records, stamp the items withdrawn and dispose of them according to the rules (donate, sell, recycle).
Weeding a reference collection: reference works are judged mainly by currency - keep only the latest editions of yearbooks, almanacs, directories, statistical sources, encyclopedias, dictionaries and handbooks, and remove or move superseded editions to the general stacks or archives; drop titles now available online if the electronic version is subscribed; keep standard classics and local and historical reference sources; and review the reference shelves regularly, for example every year.', null, '[{"point": "Purpose of weeding (deselection): remove outdated, inaccurate, worn, duplicate or unused items so the collection stays current, reliable and attractive; saves space; shows gaps for acquisition", "marks": 1}, {"point": "Purpose of inventory (stock verification): check the actual stock against records - find missing/ lost, misshelved or damaged items, correct the catalogue, plan replacement and security, accountability for public property", "marks": 1}, {"point": "Weeding the general collection: written weeding policy; criteria such as CREW/ MUSTIE (misleading, ugly, superseded, trivial, irrelevant, elsewhere), age by subject (e.g. computers/ medicine 3-5 years), no circulation for several years, duplicates, condition; staff/ faculty consultation; withdraw records, discard/ donate/ sell by rules", "marks": 1.5}, {"point": "Weeding the reference collection: keep only the latest editions of directories, yearbooks, almanacs, encyclopedias, handbooks; remove superseded editions or move to stacks/ archives; replace print with online versions; keep classics and local/ historical works; review regularly (e.g. yearly)", "marks": 1.5}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'library-science'), null)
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
You are a Librarian at Sherubtse College, serving around 2000 students and 300 teaching staff. You see a dire need to automate your library. Write a proposal to your college Director on the need to automate your library. Begin your proposal by explaining the purpose and benefits of an automated library both to the college library users and the library staff. You may also explain briefly the basic steps that you plan to undertake to automate your library.

Proposal part 1: the purpose of automating the Sherubtse College library (introduction to the Director: the present situation and why automation is needed). (10 marks)', 'To: The Director, Sherubtse College
Subject: Proposal for the automation of the college library
Background: the library serves about 2000 students and 300 teaching staff with a collection of books, journals and other materials that is still managed manually with accession registers, card catalogues and issue cards.
Problems: searching the card catalogue is slow and users cannot tell whether a book is on the shelf; issue and return are slow, with long queues at peak times; keeping track of overdue books and fines, reservations and journal issues by hand causes errors and losses; stock verification takes weeks; statistics for planning are hard to produce; and nothing is available to users outside the library.
Purpose of automation: to use an integrated library management system (ILMS) - preferably open-source software such as Koha - to computerise all housekeeping operations (acquisition, cataloguing, circulation, serials control, stock-taking and reports) and provide a web OPAC, so that the library gives fast, accurate, user-friendly service, makes the best use of its collection and staff, connects to e-resources, and keeps pace with the needs of a growing college.', null, '[{"point": "Proposal format: addressed to the Director, subject, background of the library (collection, 2000 students, 300 teachers), signature", "marks": 2}, {"point": "Present problems of a manual library: card catalogue/ registers slow and error-prone, long queues at the counter, hard to know availability, overdue tracking and fines by hand, stock-taking difficult, no remote access", "marks": 4}, {"point": "Purpose: use an integrated library management system (ILMS) to computerise acquisition, cataloguing, circulation, serials, OPAC; efficient, accurate service; access to e-resources; meet the needs of a growing college and RUB standards", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-library2012-case1', 1, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
You are a Librarian at Sherubtse College, serving around 2000 students and 300 teaching staff. You see a dire need to automate your library. Write a proposal to your college Director on the need to automate your library. Begin your proposal by explaining the purpose and benefits of an automated library both to the college library users and the library staff. You may also explain briefly the basic steps that you plan to undertake to automate your library.

Proposal part 2: the benefits of an automated library to the college library users (students and teaching staff). (15 marks)', 'Benefits to users (students and teachers):
1. Easy searching: a web OPAC lets users search the whole collection at any time, from the library, hostels, departments or home, by author, title, subject, keyword or ISBN, and see at once whether a copy is available, where it is shelved and when a borrowed copy is due.
2. Faster circulation: barcode (or RFID) based issue and return takes seconds, reducing queues; users can renew and reserve books online and get e-mail or SMS reminders before due dates and alerts when reserved books arrive.
3. Access to digital resources: the OPAC can link to e-books, e-journals and databases subscribed by the college and to a digital repository of theses, projects and past question papers, including remote access.
4. Better information services: personal user accounts, course reading lists, new-arrival lists and selective dissemination of information (SDI) by subject; purchase suggestions online; and library staff freed from clerical work can spend more time helping users and teaching information literacy.
5. Fairness and accuracy: correct records of loans and fines, fewer lost books, and better availability of popular titles.', null, '[{"point": "Web OPAC: search 24x7 from anywhere by author, title, subject, keyword; see availability, location and due date", "marks": 4}, {"point": "Faster, accurate circulation with barcodes/ RFID, self-check; online renewal and reservation; e-mail/ SMS alerts for due dates and new arrivals", "marks": 4}, {"point": "Access to e-resources and digital library/ institutional repository (theses, past papers), links from OPAC; remote access", "marks": 4}, {"point": "Better services: user accounts, reading lists for courses, current awareness/ SDI, quicker acquisition of requested books, more time of staff for reference and information literacy", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-library2012-case1', 2, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
You are a Librarian at Sherubtse College, serving around 2000 students and 300 teaching staff. You see a dire need to automate your library. Write a proposal to your college Director on the need to automate your library. Begin your proposal by explaining the purpose and benefits of an automated library both to the college library users and the library staff. You may also explain briefly the basic steps that you plan to undertake to automate your library.

Proposal part 3: the benefits of an automated library to the library staff. (10 marks)', 'Benefits to the library staff:
1. Less routine work: the system replaces registers, catalogue cards and issue cards; cataloguing is quicker because MARC records can be imported (copy cataloguing) from the Library of Congress, other libraries or Z39.50 servers, and barcode and spine labels are printed automatically.
2. Accuracy and control: due dates, overdue notices and fines are calculated automatically; reservations, serials check-in and claims, orders and the book budget are tracked; duplicates are detected before ordering.
3. Better management: statistics and reports (circulation, most-used titles, acquisitions, user visits) are produced instantly for planning, budgeting and the annual report; stock verification is done with barcode scanners in days instead of weeks; records are backed up and secure.
4. Professional development and cooperation: staff learn ICT skills, spend more time on reference and user education, and the library can share catalogue records and resources with other colleges of the Royal University of Bhutan.', null, '[{"point": "Saves time and labour: no repetitive manual work (registers, cards, filing); copy cataloguing (MARC records imported from LC/ other libraries); spine/ barcode labels printed", "marks": 3}, {"point": "Accuracy and control: automatic overdue and fine calculation, reservations, serials check-in and claims, budget/ order tracking, duplicate checking", "marks": 3}, {"point": "Management: instant statistics and reports for planning and the annual report, easy stock verification with barcode scanners, security; data backup", "marks": 2}, {"point": "Professional growth: staff move to user services, skills in ICT; resource sharing/ networking with other RUB colleges", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-library2012-case1', 3, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 1
You are a Librarian at Sherubtse College, serving around 2000 students and 300 teaching staff. You see a dire need to automate your library. Write a proposal to your college Director on the need to automate your library. Begin your proposal by explaining the purpose and benefits of an automated library both to the college library users and the library staff. You may also explain briefly the basic steps that you plan to undertake to automate your library.

Proposal part 4: the basic steps you plan to undertake to automate the library. (15 marks)', 'Basic steps to automate the library:
1. Planning: form a small automation committee (librarian, IT staff, faculty representative); study present operations and users'' needs; set objectives; prepare a budget for hardware, software, barcodes, training and data entry; prepare a time plan; and get the Director''s approval.
2. Selection of software and hardware: choose an integrated library management system - an open-source system such as Koha is recommended (no licence fee, MARC 21 and Z39.50 support, web OPAC, active community) - and procure a server, computers, barcode printers and scanners, network connection, UPS and Internet access.
3. Data conversion (retrospective conversion): weed the collection first, then enter or import bibliographic records using standard rules (AACR2/ RDA, MARC 21, DDC call numbers), attach a barcode label to every item, and enter member records for students and staff.
4. Installation, configuration and training: install and configure the system (circulation rules, loan periods, fines, patron categories), train the library staff, and give orientation to users; implement module by module - cataloguing and OPAC, then circulation, acquisition and serials - with a pilot test.
5. Go-live and evaluation: switch over from the manual system, monitor problems, take regular backups, maintain security, and plan future upgrades such as RFID, a digital repository and remote access to e-resources.', null, '[{"point": "Planning: automation committee, needs assessment/ feasibility study, objectives, budget (hardware, software, training, barcodes), time plan, approval", "marks": 3}, {"point": "Choice of software (ILMS such as Koha - open source, MARC 21, Z39.50, web OPAC) and hardware (server, PCs, barcode printers/ scanners, network, UPS, Internet)", "marks": 3}, {"point": "Data conversion (retrospective conversion): standard cataloguing (AACR2/ RDA, MARC 21, DDC), entering/ importing records, barcoding every item, entering member data", "marks": 4}, {"point": "Installation, configuration (circulation rules, patron categories), staff training and user orientation; module-wise implementation (cataloguing, circulation, OPAC, acquisition, serials); pilot test", "marks": 3}, {"point": "Go-live, evaluation, maintenance and backup, security, future upgrades (RFID, digital repository)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-library2012-case1', 4, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
You are a Librarian at the Royal Thimphu College. It has been brought to your notice that most students rely on the Internet to find information to do their research and assignments, and that fewer students visit the library in person. Write a report to be submitted to the Dean of Academic Affairs what the library is doing to contribute to these students'' learning. Also mention the strengths and limitations of free web-based search services (such as Google, Google Scholar) and commercial digital databases (such as Proquest, JSTOR) in terms of their value as tools for research and for retrieving information. Provide an analysis of their different appropriate uses.

Report part 1: what the library is doing to contribute to the students'' learning (report to the Dean of Academic Affairs). (15 marks)', 'To: The Dean of Academic Affairs, Royal Thimphu College
Subject: The library''s contribution to students'' learning in the Internet age
Introduction: most students now go first to the Internet for their research and assignments and fewer visit the library in person. This report explains how the library supports their learning, both in the building and online.
1. Collections and access: the library keeps a print collection matched to the curriculum, with reserve copies of course texts; it subscribes (alone or through consortia) to e-journals, e-books and databases, available on campus and remotely; its web OPAC can be searched at any time; and it links students to quality open-access sources and to a digital repository of college publications and projects.
2. Information literacy: orientation for new students and workshops and class sessions, planned with teachers, on how to search effectively, evaluate sources, cite correctly, avoid plagiarism and use reference managers.
3. Research help and services: reference help in person, by e-mail and chat; subject guides; new-arrival and current awareness alerts; inter-library loan for material we do not hold.
4. Space and facilities: quiet and group study areas, computers, printing and Wi-Fi, and extended opening hours during examinations.
5. Promotion: the library markets its resources through the college website, social media, displays and events.
Recommendation: work with faculty so that assignments require scholarly sources, survey students'' needs, and promote the e-resources so that students use the library online as well as in person.', null, '[{"point": "Report format: to the Dean, subject, introduction of the issue (students relying on the Internet, fewer visits)", "marks": 2}, {"point": "Collections and access: curriculum-based print collection, reserve/ course books, e-resources and databases with remote access, web OPAC, links to quality open-access sources; digital repository", "marks": 4}, {"point": "Information literacy: orientation, workshops/ classes on searching, evaluating sources, citing and avoiding plagiarism, reference management; embedded in courses with faculty", "marks": 4}, {"point": "Services and space: reference/ research help (in person, e-mail, chat), subject guides, current awareness, ILL; quiet and group study space, computers/ Wi-Fi, extended hours; promotion through social media and events", "marks": 3}, {"point": "Plans/ recommendations: work with faculty to require scholarly sources, survey users, market the e-resources", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 15,
    1620, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-library2012-case2', 1, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 9.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 4.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
You are a Librarian at the Royal Thimphu College. It has been brought to your notice that most students rely on the Internet to find information to do their research and assignments, and that fewer students visit the library in person. Write a report to be submitted to the Dean of Academic Affairs what the library is doing to contribute to these students'' learning. Also mention the strengths and limitations of free web-based search services (such as Google, Google Scholar) and commercial digital databases (such as Proquest, JSTOR) in terms of their value as tools for research and for retrieving information. Provide an analysis of their different appropriate uses.

Report part 2: the strengths and limitations of free web-based search services such as Google and Google Scholar as tools for research and for retrieving information. (12 marks)', 'Free web-based search services (Google, Google Scholar)
Strengths: they are free and available anywhere at any time; very fast and easy to use with a single search box; they cover a huge range of material, including web pages, news, government and grey literature, open-access articles, theses and books (Google Books). Google Scholar focuses on scholarly literature from many publishers and repositories, shows how often a work is cited ("cited by") and related articles, finds free versions, and can link to the library''s subscribed full text (library links). They are good for getting started, finding known items and seeing what exists.
Limitations: Google has no quality control - results include unreliable, biased, outdated or commercial content, and students may not judge it critically; searches return far too many results, ranked by an algorithm (popularity, links, advertising) rather than research relevance; there are few precise search fields and filters; much scholarly full text is behind paywalls; Google Scholar does not reveal what it covers or how up to date it is, includes non-peer-reviewed and predatory journal items and has citation errors; results cannot be exported or limited as reliably as in databases; and users'' searches are tracked.', null, '[{"point": "Strengths: free, fast, easy (one search box), huge coverage including grey literature, news, open-access papers, books (Google Books); Google Scholar - scholarly focus, citation counts (''cited by''), related articles, links to library holdings and free versions; available anywhere", "marks": 6}, {"point": "Limitations: no quality control (Google) - unreliable, biased or commercial content; too many results, ranking by popularity/ algorithm not relevance to research; limited advanced search/ filters; many full texts behind paywalls; Google Scholar coverage and dates unclear, includes predatory/ non-peer-reviewed items, citation errors; privacy and advertising", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-library2012-case2', 2, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
You are a Librarian at the Royal Thimphu College. It has been brought to your notice that most students rely on the Internet to find information to do their research and assignments, and that fewer students visit the library in person. Write a report to be submitted to the Dean of Academic Affairs what the library is doing to contribute to these students'' learning. Also mention the strengths and limitations of free web-based search services (such as Google, Google Scholar) and commercial digital databases (such as Proquest, JSTOR) in terms of their value as tools for research and for retrieving information. Provide an analysis of their different appropriate uses.

Report part 3: the strengths and limitations of commercial digital databases such as ProQuest and JSTOR as tools for research and for retrieving information. (12 marks)', 'Commercial digital databases (ProQuest, JSTOR)
Strengths: their content is selected and largely peer-reviewed and authoritative (scholarly journals, books, dissertations, newspapers); they give reliable full text and stable archives (JSTOR holds complete back runs of many journals from volume 1; ProQuest has dissertations, newspapers and multidisciplinary journals); records are indexed with subject headings and abstracts, so advanced searching by field, controlled vocabulary and filters (peer-reviewed only, date, document type, subject) give precise and relevant results; citations can be exported to reference managers and formatted; they are ideal for literature reviews and academic research.
Limitations: subscriptions are expensive, which is a burden for colleges in Bhutan; access is limited to registered members of the institution, often only on campus or by login/ proxy; coverage is limited to the titles licensed (no single database has everything), and JSTOR has a "moving wall" so the most recent years of many journals are missing; each database has its own interface and users need training; local and Bhutan-specific content and grey literature are poorly covered.', null, '[{"point": "Strengths: selected, peer-reviewed, authoritative content; full text and stable archives (JSTOR back runs); controlled vocabulary/ subject indexing, advanced search fields and filters (peer-reviewed, date, document type, subject), abstracts; export to reference managers, citation tools; theses (ProQuest Dissertations), newspapers; reliable for academic work", "marks": 6}, {"point": "Limitations: costly subscriptions (affordability for Bhutanese colleges), access only to members/ via library, sometimes only on campus or with login; coverage limited to licensed titles; JSTOR moving wall (recent issues missing); different interfaces need training; not all subjects/ local content covered", "marks": 6}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-library2012-case2', 3, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'CASE 2
You are a Librarian at the Royal Thimphu College. It has been brought to your notice that most students rely on the Internet to find information to do their research and assignments, and that fewer students visit the library in person. Write a report to be submitted to the Dean of Academic Affairs what the library is doing to contribute to these students'' learning. Also mention the strengths and limitations of free web-based search services (such as Google, Google Scholar) and commercial digital databases (such as Proquest, JSTOR) in terms of their value as tools for research and for retrieving information. Provide an analysis of their different appropriate uses.

Report part 4: an analysis of the different appropriate uses of free web search services and commercial databases, and your recommendation to students. (11 marks)', 'Analysis of appropriate uses:
Free web search services are best for: exploratory searches when starting a topic; quick background and current information (news, organisations, statistics); finding a known item or a free open-access version of an article; government reports and other grey literature; and, with Google Scholar, a broad overview of scholarly work on a topic and tracing who has cited a key paper.
Commercial databases are best for: systematic literature searches for assignments, projects and theses; finding peer-reviewed, authoritative sources; precise searching within a discipline using subject terms and filters; reliable full text, including older journal archives (JSTOR) and dissertations (ProQuest).
The two complement each other rather than compete: a good researcher may begin with Google or Google Scholar, then search the subject databases for quality sources, and use Google Scholar''s library links to reach subscribed full text. Whatever the tool, students must evaluate each source (currency, relevance, authority, accuracy and purpose) and cite it properly.
Recommendation: the library will strengthen information literacy sessions in courses, link its databases from the website and Google Scholar, and promote remote access, so that students who rely on the Internet still benefit from the library''s resources and expertise.', null, '[{"point": "Free web search: starting/ exploratory searches, background and current information, finding known items or open-access versions, government/ grey literature, news, checking citations; Google Scholar for broad scholarly overview and citation tracking", "marks": 4}, {"point": "Commercial databases: systematic literature searches, peer-reviewed sources for assignments and theses, historical/ archival journal runs, discipline-specific precise searches, reliable full text", "marks": 4}, {"point": "They complement each other: use both, evaluate sources (CRAAP - currency, relevance, authority, accuracy, purpose), access subscribed full text through the library; information literacy training; conclusion", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 11,
    1188, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "source": {"title": "BCSE 2012 Main Examination, Technical Paper III, Library Science", "year": 2012, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-library2012-case2', 4, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2012 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.5, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Five Laws of Library Science ("Books are for use", "Every reader his or her book" and so on) were formulated in 1931 by', null, 'S. R. Ranganathan set out the five laws in The Five Laws of Library Science (1931).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'S. R. Ranganathan', true, 1), ('B', 'Paul Otlet', false, 2), ('C', 'Charles Ammi Cutter', false, 3), ('D', 'Melvil Dewey', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following is a list of subject headings rather than a library classification scheme?', null, 'Sears (like LCSH and MeSH) gives controlled subject headings for catalogue entries; DDC, UDC and Colon Classification are classification schemes that give class numbers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'library-science'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, Library Science): BCSE 2012, batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'library-science'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Colon Classification', false, 1), ('B', 'Dewey Decimal Classification', false, 2), ('C', 'Universal Decimal Classification', false, 3), ('D', 'Sears List of Subject Headings', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
commit;

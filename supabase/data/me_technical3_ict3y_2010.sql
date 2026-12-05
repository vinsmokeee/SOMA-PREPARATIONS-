-- ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'ict', 'ICT' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'ict') is null then raise exception 'unknown specialisation ict'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The use of physiological properties for identification for security purposes is called ______.', null, 'Biometrics identifies people by physiological (fingerprint, iris, face) or behavioural traits; a fingerprint is one example of a biometric.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Cryogenics', false, 1), ('B', 'Cybernetics', false, 2), ('C', 'Fingerprints', false, 3), ('D', 'Biometrics', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '______ is not a method of security attack.', null, 'Encapsulation is an OOP/ networking concept (wrapping data), not an attack; spoofing, sniffing and hacking are attacks.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Sniffing', false, 1), ('B', 'Encapsulation', true, 2), ('C', 'Spoofing', false, 3), ('D', 'Hacking', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the OSI model, HTTP works at layer ______.', null, 'HTTP is an application-layer protocol: layer 7 of the OSI model.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4', false, 1), ('B', '5', false, 2), ('C', '6', false, 3), ('D', '7', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In software testing, white box testing examines ______.', null, 'White box (structural) testing examines the internal logic and code paths of the program; black box testing looks only at inputs and outputs.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Both (a) and (b)', false, 1), ('B', 'Internal logical structure', true, 2), ('C', 'None of the above', false, 3), ('D', 'Input and output with focusing on the internal logical structures', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'E1 refers to a bandwidth size of ______ Mbps.', null, 'An E1 line carries 32 channels of 64 kbps = 2.048 Mbps (about 2 Mbps); T1 is 1.544 Mbps.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '12', false, 1), ('B', '20', false, 2), ('C', '4', false, 3), ('D', '2', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'IP address 127.0.0.1 is called ______ address.', null, '127.0.0.1 is the loopback address: traffic sent to it returns to the same host without reaching the network.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Loop front', false, 1), ('B', 'Class A', false, 2), ('C', 'Reserved', false, 3), ('D', 'Loop back', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A network device used to filter traffic between two or more networks is called ______.', null, 'A firewall filters (allows or blocks) traffic between networks according to security rules.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Firewall', true, 1), ('B', 'Router', false, 2), ('C', 'Switch', false, 3), ('D', 'Hub', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which one of the following key types is used to enforce referential integrity between database tables?', null, 'A foreign key refers to the primary key of another table, so the DBMS can enforce referential integrity.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Candidate key', false, 1), ('B', 'Foreign key', true, 2), ('C', 'Super key', false, 3), ('D', 'Primary key', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which subset of Structured Query Language is used to create and modify a database schema?', null, 'Data Definition Language (CREATE, ALTER, DROP) creates and modifies the database schema.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Data definition language', true, 1), ('B', 'Data structure language', false, 2), ('C', 'Database schema language', false, 3), ('D', 'Database manipulation language', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Kinley is a security administrator for a bank''s network. To detect hacking attempts she installed a program on her servers that imitates a well-known operating system vulnerability and reports exploitation attempts to the chief information officer. What is this strategy called?', null, 'A honeypot is a decoy system that looks vulnerable, to attract, detect and study attackers.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Honey pot', true, 1), ('B', 'Man trap', false, 2), ('C', 'Bear trap', false, 3), ('D', 'Firewall', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Binary search requires that the list to be searched is ______.', null, 'Binary search repeatedly halves a sorted (ordered) list, so the list must be in order.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M12', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M12' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above', false, 1), ('B', 'Ordered', true, 2), ('C', 'Vector', false, 3), ('D', 'Random', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M12';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ______ determines whether a project should go forward.', null, 'The feasibility assessment (study) decides whether the project is technically, economically and operationally worth going ahead.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Feasibility assessment', true, 1), ('B', 'System evaluation', false, 2), ('C', 'Program specification', false, 3), ('D', 'Opportunity identification', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '______ spend most of their time in the beginning stages of the SDLC, talking with end users, gathering information, documenting systems and proposing solutions.', null, 'Systems analysts work mainly in the early SDLC stages: investigating, gathering requirements from users, documenting and proposing solutions.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Systems analysts', true, 1), ('B', 'Project managers', false, 2), ('C', 'Network engineers', false, 3), ('D', 'Database administrators', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a correct association (relationship) of a use case diagram?', null, 'Use case diagrams use <<include>> and <<extend>> relationships (and generalisation); exclude, except and between are not relationships.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Except', false, 1), ('B', 'Between', false, 2), ('C', 'Extend', true, 3), ('D', 'Exclude', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Coupling in OOP means ______.', null, 'Coupling measures how strongly modules depend on one another; cohesion measures how closely the elements inside one module belong together.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above', false, 1), ('B', 'The measure of strength of association between modules', true, 2), ('C', 'The measure of complexity of the algorithm used in the module', false, 3), ('D', 'The measure of likeness among the elements of a module', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is not a constraint to enforce integrity in a relational database?', null, 'NOT NULL, UNIQUE and PRIMARY KEY are integrity constraints; the schema is the structure of the database, not a constraint.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M18', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M18' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Unique', false, 1), ('B', 'Primary key', false, 2), ('C', 'Not Null', false, 3), ('D', 'Schema', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M18';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The actions in a Java class are called ______.', null, 'The behaviours (actions) of a Java class are its methods.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Subroutines', false, 1), ('B', 'Methods', true, 2), ('C', 'Functions', false, 3), ('D', 'Procedures', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the output of the program?
double bonus = 500.0;
double sales = 200000.0;
if (sales >= 300000.0)
    bonus += 250.0;
System.out.println("Bonus:" + bonus);
System.out.println("The end");', null, 'sales (200000.0) is not >= 300000.0, so bonus is unchanged at 500.0: the program prints ''Bonus:500.0'' and then ''The end''.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Bonus:250.0
The end', false, 1), ('B', 'Bonus:50.0
The end', false, 2), ('C', 'Bonus:500.0
The end', true, 3), ('D', 'Bonus:750.0
The end', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the output of the following program segment?
int n1 = 100;
int n2 = 200;
int n3 = n1 / n2;
if (n3 > 0)
{
    n2 = n1;
    n1 = n2;
}
else
{
    n1 = n2;
    n2 = n1;
}
System.out.println(n1 + " " + n2);', null, 'n3 = 100/200 = 0 (integer division), so the else branch runs: n1 = n2 = 200, then n2 = n1 = 200; it prints ''200 200''.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '200 200', true, 1), ('B', '100 100', false, 2), ('C', '100 200', false, 3), ('D', '200 100', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is an overloaded constructor?', null, 'Overloaded constructors share the class name but differ in signature (number, type or order of parameters).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A second constructor with a different identifier than the first constructor', false, 1), ('B', 'A second constructor with the same constructor heading as the first constructor', false, 2), ('C', 'A second or other multiple constructor with a different signature than any other constructor', true, 3), ('D', 'A constructor with too many program statements', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Partial dependence on a concatenated key in a relational database table violates ______.', null, 'Second normal form forbids non-key attributes depending on only part of a composite (concatenated) key.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '1 NF', false, 1), ('B', 'ACID rule', false, 2), ('C', '2 NF', true, 3), ('D', 'Primary key constraint', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A class which can use all the features of an established class is', null, 'A subclass inherits (can use) the features of an existing superclass and may add its own.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A static class', false, 1), ('B', 'A superclass', false, 2), ('C', 'Overloaded', false, 3), ('D', 'A subclass', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A DNS query uses the following protocol and port combination.', null, 'Ordinary DNS queries are sent over UDP to port 53 (TCP port 53 is used for zone transfers and large responses).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M26', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M26' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'TCP and port 53', false, 1), ('B', 'UDP and port 125', false, 2), ('C', 'HTTP and port 80', false, 3), ('D', 'UDP and port 53', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M26';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Boolean expression A >= B is equivalent to which of the following expressions?', null, 'A >= B is true exactly when A < B is false, i.e. not (A < B).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M27', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M27' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'not (B >= A)', false, 1), ('B', 'A != B', false, 2), ('C', 'not (A < B)', true, 3), ('D', 'not (A > B)', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M27';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The do...while loop is ideal for loop structures that', null, 'A do...while loop tests its condition after the body, so the body always runs at least once.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Repeat some process a fixed number of times', false, 1), ('B', 'Must execute some process at least one time', true, 2), ('C', 'Must check the loop condition before the loop body is executed', false, 3), ('D', 'Do all of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When the encryption key cannot be calculated from the decryption key, and vice versa, in a reasonable amount of time, the cryptography algorithm used is ______.', null, 'In asymmetric (public-key) cryptography the private key cannot feasibly be derived from the public key; symmetric ciphers use the same (or easily derived) key.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above', false, 1), ('B', 'Asymmetric', true, 2), ('C', 'Asymptotic', false, 3), ('D', 'Symmetric', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'What is the primary purpose of an Iterator object?', null, 'An Iterator lets a program visit the elements of a collection one at a time (hasNext(), next()).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'To step through the objects of a collection one at a time', true, 1), ('B', 'To play an audio clip', false, 2), ('C', 'To display a graphical object', false, 3), ('D', 'To add new objects to a collection', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. Answer the following on database transactions.
a) Name the four characteristics required of all database transactions. (2 marks)
b) Explain any one of them. (3 marks)', 'a) The four properties are ACID: Atomicity, Consistency, Isolation and Durability.
b) Atomicity (example of one explained): a transaction is an indivisible unit of work - either all of its operations are carried out or none of them is. If any step fails (an error, power cut or crash), the DBMS rolls back the steps already done, using its log, so the database is left as it was before the transaction began. Example: transferring Nu. 5,000 from account A to account B needs two updates (debit A, credit B); atomicity ensures that the money is never taken from A without being added to B.
(Other acceptable explanations: Consistency - a transaction takes the database from one valid state to another, respecting all constraints; Isolation - concurrent transactions do not see each other''s partial results, as if run one after another (locking, isolation levels); Durability - once committed, the changes survive failures because they are written to the log/ disk.)', null, '[{"point": "a) The ACID properties: Atomicity, Consistency, Isolation, Durability (0.5 each)", "marks": 2}, {"point": "b) A correct explanation of one property (meaning, why it matters) with an example, e.g. atomicity in a funds transfer", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2010-part2', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. Write a C program to produce a multiplication table. The program must get an integer input and output its multiplication table from 1 to 12. The program should check for valid input from the user. If the input is not an integer but something else like a character, then it should provide an appropriate message and get the input again. If the input is zero, the program does not do anything but outputs the message "Any number multiplied by zero is a zero". Below is an example of how the output should look (when the user inputs the integer 9):
9 x 1 = 9
9 x 2 = 18
9 x 3 = 27
...
9 x 11 = 99
9 x 12 = 108', '#include <stdio.h>

int main(void)
{
    int n, i, c;

    printf("Enter an integer: ");
    while (scanf("%d", &n) != 1) {              /* input was not an integer */
        while ((c = getchar()) != ''\n'' && c != EOF)
            ;                                   /* discard the bad input */
        printf("Invalid input. Please enter an integer: ");
    }

    if (n == 0) {
        printf("Any number multiplied by zero is a zero\n");
    } else {
        for (i = 1; i <= 12; i++)
            printf("%d x %d = %d\n", n, i, n * i);
    }
    return 0;
}
Explanation: scanf returns the number of items read, so a value other than 1 means the user typed something that is not an integer; the inner loop throws away the rest of that line and the user is asked again. Zero prints only the required message; any other integer prints its table from 1 to 12 in the format ''n x i = product''. (A stricter version reads the whole line with fgets and checks it with strtol, so that input such as ''9abc'' is also rejected.)', null, '[{"point": "Correct program structure: #include <stdio.h>, main(), variables declared, compiles", "marks": 1}, {"point": "Input validation: checks the return value of scanf (or reads a line and parses it), prints a message, clears the bad input and asks again in a loop", "marks": 2}, {"point": "Zero handled: prints ''Any number multiplied by zero is a zero'' and does nothing else", "marks": 1}, {"point": "Loop from 1 to 12 printing ''n x i = n*i'' in the required format", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2010-part2', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 3. Answer the following on object-oriented programming (OOP).
a) What do you understand by polymorphism in OOP? (3 marks)
b) List two other concepts of OOP. (2 marks)', 'a) Polymorphism (''many forms'') is the ability of one name, interface or operation to behave differently depending on the type of object it acts on. Compile-time (static) polymorphism is achieved by method or operator overloading - several methods with the same name but different parameter lists, chosen by the compiler. Run-time (dynamic) polymorphism is achieved by method overriding: a subclass redefines a method of its superclass and the version run is decided at run time by the actual object (dynamic binding). Example: a superclass Shape has a method draw(); Circle and Square override it; for a list of Shape references, calling shape.draw() draws a circle or a square as appropriate, so new shapes can be added without changing the calling code.
b) Two other OOP concepts (any two): encapsulation (bundling data and methods in a class and hiding the data behind methods), inheritance (a subclass reuses and extends a superclass), abstraction (showing only essential features through abstract classes or interfaces), classes and objects, message passing.', null, '[{"point": "a) Meaning: one interface/ name, many forms - the same message or method call behaves differently depending on the object''s class (1)", "marks": 1}, {"point": "a) Kinds: compile-time (method/ operator overloading) and run-time (method overriding through inheritance and dynamic binding) (1)", "marks": 1}, {"point": "a) A correct example, e.g. shape.draw() drawing a circle or a square (1)", "marks": 1}, {"point": "b) Any two of: encapsulation, inheritance, abstraction, classes and objects, message passing (1 each)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2010-part2', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 4. In the Internet world, servers are said to reside on "well-known ports".
a) What does this mean? (2 marks)
b) Outline how ports are used (both in the initial and in subsequent packets) as a document is retrieved from a WWW server. (3 marks)', 'a) A port number identifies a particular service (process) on a host. Common server programs listen on fixed, standard port numbers - the well-known ports 0-1023 assigned by IANA - so that any client knows where to find the service without asking: for example HTTP 80, HTTPS 443, FTP 21, SMTP 25, DNS 53, SSH 22.
b) Retrieving a web page:
- Initial packet: the browser''s TCP layer chooses a temporary (ephemeral) source port above 1023, e.g. 49152, and sends a TCP SYN segment from client IP:49152 to server IP:80 (the well-known HTTP port).
- The server replies with SYN-ACK from server IP:80 to client IP:49152; the client sends ACK, completing the three-way handshake.
- Subsequent packets: the HTTP GET request goes from port 49152 to port 80; the document comes back in segments from port 80 to port 49152, acknowledged by the client; finally FIN segments close the connection, all with the same pair of ports.
- The four values (client IP, client port, server IP, server port) identify the connection, so the server can serve many clients (or several tabs of one client, each with its own ephemeral port) on port 80 at the same time.', null, '[{"point": "a) Server programs listen on fixed, standard port numbers (0-1023, assigned by IANA) so clients know where to connect, e.g. HTTP 80, HTTPS 443, SMTP 25, DNS 53 (2)", "marks": 2}, {"point": "b) Initial packet: client picks a temporary (ephemeral) source port above 1023 and sends the TCP SYN to the server IP, destination port 80 (1)", "marks": 1}, {"point": "b) Replies come from source port 80 to the client''s ephemeral port; later packets (handshake, HTTP GET, response data, ACKs, FIN) keep the same port pair (1)", "marks": 1}, {"point": "b) The socket pair (client IP, client port, server IP, port 80) identifies the connection, so many clients/ tabs can use port 80 at once (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2010-part2', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: ICT organisation of Multi-Enterprise
Multi-Enterprise is a big company dealing in about 10 business lines such as computers, furniture, software, consultancy, mining of gold and precious metals, beverages, etc. Each line of business is headed by a chief executive officer (CEO). The whole company is controlled by a Board of Directors (the Board for short). The company is headquartered in the capital city (a fairly small city) of the country. The headquarters of the different line businesses are all located in that city, but at different locations; some are at the heart of the city while others are at the periphery. There are about 100-200 people working in each of the headquarter offices. The enterprise has offices in different parts of the country, one in each of the 40 provinces, with about 50-100 people in each. These provincial offices serve all the head offices.
Each head/ provincial office has a local area network, its own website, an HR system, a procurement system, a budget system and a mail system. The ICT systems are taken care of by an ICT section with 2 network administrators, 2 database managers, a programmer, 3 technicians and a help desk with two more technicians. The section is headed by a chief ICT officer. Each office is connected to the Internet through a 45 Mbps leased line connection.
You are an ICT expert brought in by the Board of Directors to look at how ICT is organised in the company, with the final objective to streamline it and make ICT more efficient and cost-effective.

1. Pictorially document the local area network in a typical office, mentioning the kinds of servers the network might contain, the systems the office has, connectivity and all network equipment. Show the DMZ clearly and appropriately locate the servers and systems the office has. For each of the servers you would encounter, name potential server software or software systems you might see. (10 marks)', 'The drawing should show, from the outside in:
- The 45 Mbps leased line from the ISP ending on a border router.
- A firewall (or a pair of firewalls) with three interfaces: outside (Internet), the DMZ, and the inside LAN. Traffic from the Internet may reach only the DMZ servers on the needed ports (80/443, 25, 53); the inside LAN can reach the DMZ and the Internet; the DMZ cannot open connections into the LAN except to named services (e.g. the mail relay to the internal mail store).
- DMZ: public web server (Apache, Nginx or Microsoft IIS hosting the office website), mail gateway/ relay with anti-spam and anti-virus (Postfix/ Sendmail or Exchange Edge), external DNS server (BIND or Windows DNS), and a proxy/ reverse proxy (Squid, Nginx).
- Inside LAN: a core switch (layer 3) with VLANs for servers, staff and management; access switches on each floor; wireless access points; user PCs, laptops, network printers and IP phones.
- Server VLAN: database server (Oracle, Microsoft SQL Server, MySQL or PostgreSQL) holding the data of the HR, procurement and budget application servers (web applications on Tomcat/ IIS); internal mail server/ mailbox store (Exchange, Zimbra, Dovecot); directory and authentication server (Active Directory or OpenLDAP); DHCP and internal DNS; file and print server (Windows Server or Samba); anti-virus management server; backup server with tape/ disk (e.g. Veeam, Bacula); monitoring (Nagios/ Zabbix).
Labels should give the equipment and the zones; an uninterruptible power supply and a server rack/ room may also be shown.', null, '[{"point": "Diagram: Internet leased line -> border router -> firewall with three zones (outside, DMZ, inside LAN); core/ distribution switch, access switches/ VLANs, Wi-Fi access points, user PCs, printers (3)", "marks": 3}, {"point": "DMZ correctly holds the public-facing servers: web server, mail gateway/ relay, external DNS, (reverse) proxy (2)", "marks": 2}, {"point": "Internal servers placed on the inside/ server VLAN: database server, HR, procurement and budget application servers, internal mail store, directory/ authentication (AD/ LDAP), DHCP/ internal DNS, file/ print, backup (2)", "marks": 2}, {"point": "Server software named for each: e.g. Apache/ Nginx/ IIS; Postfix/ Exchange; BIND; Squid; MySQL/ PostgreSQL/ Oracle/ SQL Server; Active Directory/ OpenLDAP; ISC DHCP; Samba; backup software; OS Linux/ Windows Server (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2010-case1', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: ICT organisation of Multi-Enterprise
Multi-Enterprise is a big company dealing in about 10 business lines such as computers, furniture, software, consultancy, mining of gold and precious metals, beverages, etc. Each line of business is headed by a chief executive officer (CEO). The whole company is controlled by a Board of Directors (the Board for short). The company is headquartered in the capital city (a fairly small city) of the country. The headquarters of the different line businesses are all located in that city, but at different locations; some are at the heart of the city while others are at the periphery. There are about 100-200 people working in each of the headquarter offices. The enterprise has offices in different parts of the country, one in each of the 40 provinces, with about 50-100 people in each. These provincial offices serve all the head offices.
Each head/ provincial office has a local area network, its own website, an HR system, a procurement system, a budget system and a mail system. The ICT systems are taken care of by an ICT section with 2 network administrators, 2 database managers, a programmer, 3 technicians and a help desk with two more technicians. The section is headed by a chief ICT officer. Each office is connected to the Internet through a 45 Mbps leased line connection.
You are an ICT expert brought in by the Board of Directors to look at how ICT is organised in the company, with the final objective to streamline it and make ICT more efficient and cost-effective.

2. If appropriate IP addressing had been employed, what class of IP addressing would you expect to see in the LAN and why? For each of the servers identified above in question 1, assign IP addresses. State a reason why some servers might have more than one IP address. What kind of IP addresses could these be? Assign these IP addresses also to the appropriate servers. (10 marks)', 'Class of addressing: the LAN should use private IP addresses (RFC 1918), because they are free, cannot be routed on the Internet (an extra layer of protection) and give plenty of addresses; the few public addresses from the ISP are shared through NAT on the firewall. For an office of 100-200 users with a few VLANs, class C private networks such as 192.168.x.0/24 per VLAN are enough (a company-wide plan could use the class A block 10.0.0.0/8, e.g. 10.<office>.<vlan>.0/24).
Example plan:
- DMZ 192.168.100.0/24 (gateway 192.168.100.1 on the firewall): web server 192.168.100.10, mail relay 192.168.100.11, external DNS 192.168.100.12, proxy 192.168.100.13.
- Server VLAN 192.168.10.0/24 (gateway .1): database 192.168.10.10, HR application 192.168.10.11, procurement 192.168.10.12, budget 192.168.10.13, internal mail store 192.168.10.14, directory/ authentication 192.168.10.15, DHCP and internal DNS 192.168.10.16, file and print 192.168.10.17, backup 192.168.10.18.
- Staff VLANs 192.168.20.0/24, 192.168.21.0/24 (addresses by DHCP); management VLAN 192.168.99.0/24.
More than one address: some servers have two network cards (multi-homed), for example a mail relay with one interface in the DMZ and one on the internal LAN, or the firewall/ proxy itself; a server may also host several websites or services, each on its own address, and a public-facing server is reached from the Internet by a public address.
Kinds of addresses: public (globally routable) addresses from the ISP''s block, e.g. 203.0.113.10 for the web server, 203.0.113.11 for mail (MX) and 203.0.113.12 for DNS, mapped by static NAT on the firewall to their private DMZ addresses 192.168.100.10-12; plus their private internal addresses.', null, '[{"point": "Private addresses (RFC 1918) - class C 192.168.x.0/24 per VLAN, or class B 172.16.0.0/12 or class A 10.0.0.0/8 for a large company; reasons: free, not routable on the Internet, plenty of hosts, security, NAT to a few public addresses (3)", "marks": 3}, {"point": "A sensible addressing plan with every server given a static address in its subnet (DMZ subnet and server VLAN), gateway addresses shown (3)", "marks": 3}, {"point": "Reason for more than one address: a server with two network interfaces (multi-homed), e.g. in the DMZ and on the LAN, or several websites/ services on one host, or a NAT mapping (2)", "marks": 2}, {"point": "Kinds: a public (globally routable) address from the ISP for Internet-facing servers - mapped by static NAT to their private DMZ address - plus a private internal address; assigned correctly to web, mail and DNS servers (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2010-case1', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: ICT organisation of Multi-Enterprise
Multi-Enterprise is a big company dealing in about 10 business lines such as computers, furniture, software, consultancy, mining of gold and precious metals, beverages, etc. Each line of business is headed by a chief executive officer (CEO). The whole company is controlled by a Board of Directors (the Board for short). The company is headquartered in the capital city (a fairly small city) of the country. The headquarters of the different line businesses are all located in that city, but at different locations; some are at the heart of the city while others are at the periphery. There are about 100-200 people working in each of the headquarter offices. The enterprise has offices in different parts of the country, one in each of the 40 provinces, with about 50-100 people in each. These provincial offices serve all the head offices.
Each head/ provincial office has a local area network, its own website, an HR system, a procurement system, a budget system and a mail system. The ICT systems are taken care of by an ICT section with 2 network administrators, 2 database managers, a programmer, 3 technicians and a help desk with two more technicians. The section is headed by a chief ICT officer. Each office is connected to the Internet through a 45 Mbps leased line connection.
You are an ICT expert brought in by the Board of Directors to look at how ICT is organised in the company, with the final objective to streamline it and make ICT more efficient and cost-effective.

3. The headquarter offices of the company are not directly connected to each other. The Board feels the need to connect all the company offices in the capital city through their own dedicated network, a wide area network. This will make transfer of information between the different offices more secure and would also facilitate the use of collaborative facilities such as video conferencing. List the different options available to the company for creating the company wide area network (WAN) and recommend the most appropriate one, giving all reasons possible. Once the WAN is created in the capital, the Board has decided to connect the provincial offices securely to the WAN using the infrastructure of one of the ISPs. What kind of connectivity should the company pursue to establish this connection from the city WAN to the provinces? (10 marks)', 'Options for the city WAN:
1. Own or leased dark fibre between the offices (laid by the company or leased from a utility/ ISP), run as a private Ethernet ring or star - highest bandwidth (1-10 Gbps), full control, high initial cost.
2. Point-to-point leased lines from the telecom operator between each office and the main HQ - private and reliable, but costly as the number of links grows, and bandwidth is usually lower.
3. Metro Ethernet or MPLS VPN service from an ISP - the provider carries the traffic on its fibre backbone in a private virtual network; any-to-any connectivity, quality of service (QoS) for voice/ video, easy to add sites, the provider maintains it.
4. Point-to-point wireless (microwave or licensed/ unlicensed radio) links between buildings - quick to install, but affected by line of sight and weather.
5. Site-to-site VPN tunnels over the existing Internet leased lines - cheapest, but performance depends on the Internet and is less suitable for video conferencing.
Recommendation: a fibre-based metro Ethernet/ MPLS VPN from an ISP (or leased dark fibre in a ring where available), because the city is small and fibre is available; it gives high bandwidth and low delay for video conferencing and large transfers, QoS to prioritise voice and video, privacy (traffic separated from the Internet, with encryption added if needed), reliability (ring/ redundant paths, service-level agreement) and lower running cost than many separate leased lines; the Internet connections can then be consolidated at one or two central gateways.
Provinces: use the ISP''s MPLS layer-3 VPN (or leased lines) to extend the same private WAN to each provincial office; where MPLS is not available, use site-to-site IPsec VPN tunnels over the ISP''s Internet links terminating on the central firewall. Encryption (IPsec), QoS and a backup link (e.g. a second ISP or a 4G/ VSAT link) give secure, reliable connectivity.', null, '[{"point": "Options in the city: own fibre/ dark fibre leased from a utility or ISP, leased lines (point-to-point), metro Ethernet/ MPLS VPN from an ISP, point-to-point wireless (microwave/ radio links), site-to-site VPN over the existing Internet links (3)", "marks": 3}, {"point": "Recommendation with reasons: e.g. a fibre-based metro Ethernet/ MPLS service or leased dark fibre in a star/ ring to the main HQ - high bandwidth for video conferencing, low latency, private, QoS, scalable, reliable with redundancy; cost compared (4)", "marks": 4}, {"point": "Provinces: an MPLS layer-3 VPN (or leased lines) from the ISP, or site-to-site IPsec VPN tunnels over the ISP''s Internet links where MPLS is not available; encryption, QoS, backup link (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2010-case1', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: ICT organisation of Multi-Enterprise
Multi-Enterprise is a big company dealing in about 10 business lines such as computers, furniture, software, consultancy, mining of gold and precious metals, beverages, etc. Each line of business is headed by a chief executive officer (CEO). The whole company is controlled by a Board of Directors (the Board for short). The company is headquartered in the capital city (a fairly small city) of the country. The headquarters of the different line businesses are all located in that city, but at different locations; some are at the heart of the city while others are at the periphery. There are about 100-200 people working in each of the headquarter offices. The enterprise has offices in different parts of the country, one in each of the 40 provinces, with about 50-100 people in each. These provincial offices serve all the head offices.
Each head/ provincial office has a local area network, its own website, an HR system, a procurement system, a budget system and a mail system. The ICT systems are taken care of by an ICT section with 2 network administrators, 2 database managers, a programmer, 3 technicians and a help desk with two more technicians. The section is headed by a chief ICT officer. Each office is connected to the Internet through a 45 Mbps leased line connection.
You are an ICT expert brought in by the Board of Directors to look at how ICT is organised in the company, with the final objective to streamline it and make ICT more efficient and cost-effective.

4. Identify the problems with the current overall ICT set-up of the company. Suggest steps to improve it as the Board of the company desires. (10 marks)', 'Problems with the current set-up:
- Duplication: each of the 10 headquarter offices and 40 provincial offices runs its own website, HR, procurement, budget and mail systems, with its own servers and licences - expensive and hard to maintain.
- No integration: data are held separately in each office, so the Board cannot get consolidated, consistent information; provincial offices serving all head offices must deal with many systems.
- Connectivity: about 50 separate 45 Mbps Internet leased lines but no private network between offices; communication between offices goes over the Internet, insecurely.
- Staffing: a single ICT section of about ten people for 50 offices cannot support so many systems; no clear roles per office.
- Governance and security: no ICT policy, standards, security policy, backup/ disaster recovery plan or ICT strategy; cost is not controlled.
Steps to improve:
1. Set up ICT governance: an ICT steering committee under the Board, an ICT strategy and budget, standards for hardware, software and data.
2. Build a WAN connecting all offices (question 3) and centralise Internet access through one or two gateways with a firewall, reducing the number of leased lines.
3. Consolidate servers into a central data centre (with virtualisation) and a disaster-recovery site; replace the separate systems by one integrated ERP for HR, procurement and budget/ finance, one company mail system and one web portal with a section for each business line.
4. Restructure and strengthen the ICT section: system, network and security administrators, database administrators, developers, and a central help desk with remote support; train local focal persons in provinces; outsource some services where cheaper.
5. Adopt an information security policy (question 5), backups and monitoring, and service-level agreements for support.
These steps reduce cost, improve efficiency and give the Board reliable company-wide information.', null, '[{"point": "Problems: duplication - every office runs its own website, HR, procurement, budget and mail systems and servers; no integration/ consolidated reporting; 50 separate Internet leased lines; no WAN; inconsistent data and standards (3)", "marks": 3}, {"point": "Problems: a very small ICT section (about 10 staff) for 50 offices; no ICT policy, governance, security or disaster recovery; high cost and poor support (2)", "marks": 2}, {"point": "Improvements: central data centre with shared/ integrated enterprise systems (ERP for HR, procurement, budget; one mail system; one web portal), virtualisation/ cloud, WAN linking all offices, central Internet gateway, backup and DR site (3)", "marks": 3}, {"point": "Improvements: ICT governance and policy, standards, IT strategy and budget, adequate staffing/ training or outsourcing, help desk and service levels, security policy (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2010-case1', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: ICT organisation of Multi-Enterprise
Multi-Enterprise is a big company dealing in about 10 business lines such as computers, furniture, software, consultancy, mining of gold and precious metals, beverages, etc. Each line of business is headed by a chief executive officer (CEO). The whole company is controlled by a Board of Directors (the Board for short). The company is headquartered in the capital city (a fairly small city) of the country. The headquarters of the different line businesses are all located in that city, but at different locations; some are at the heart of the city while others are at the periphery. There are about 100-200 people working in each of the headquarter offices. The enterprise has offices in different parts of the country, one in each of the 40 provinces, with about 50-100 people in each. These provincial offices serve all the head offices.
Each head/ provincial office has a local area network, its own website, an HR system, a procurement system, a budget system and a mail system. The ICT systems are taken care of by an ICT section with 2 network administrators, 2 database managers, a programmer, 3 technicians and a help desk with two more technicians. The section is headed by a chief ICT officer. Each office is connected to the Internet through a 45 Mbps leased line connection.
You are an ICT expert brought in by the Board of Directors to look at how ICT is organised in the company, with the final objective to streamline it and make ICT more efficient and cost-effective.

5. ICT and information security is another area that requires improvement. There is no security policy being followed in the company. You have been asked to come out with such a policy document. List all the elements that you would reflect in the security document. (10 marks)', 'Elements of the information security policy:
1. Introduction: purpose, scope (all offices, staff, contractors, systems and data), objectives (confidentiality, integrity, availability) and references to laws and regulations.
2. Organisation and responsibilities: role of the Board, chief ICT officer, an information security officer, system owners, administrators and users; approval, review and update of the policy.
3. Asset management: inventory of hardware, software and information; owners; classification of information (public, internal, confidential) and handling rules.
4. Acceptable use: use of computers, Internet, e-mail, social media, removable media and personal devices (BYOD).
5. Access control: user registration and removal, least privilege, password rules, multi-factor authentication for remote and administrator access, periodic review of rights.
6. Network and system security: firewalls and DMZ, segmentation (VLANs), secure configuration, anti-malware, patch management, wireless security, remote access by VPN, encryption of sensitive data in storage and transit.
7. Physical and environmental security: locked server rooms, access logs, CCTV, UPS, fire protection, air conditioning.
8. Operations: change management, logging and monitoring, capacity management, secure software development and testing.
9. Backup, business continuity and disaster recovery: backup schedule and off-site copies, recovery tests, DR site.
10. Incident management: reporting, response, investigation and lessons learned.
11. Third parties: security requirements in contracts with vendors and ISPs.
12. Human resources: screening, confidentiality agreements, security awareness training, exit procedures.
13. Compliance: audits, monitoring of compliance, and disciplinary action for violations.', null, '[{"point": "Purpose, scope, roles and responsibilities (Board, chief ICT officer, security officer, users), policy approval and review (2)", "marks": 2}, {"point": "Asset management and information classification; acceptable use (Internet, e-mail, social media, personal devices); access control and password/ account management (3)", "marks": 3}, {"point": "Network and system security: firewall, antivirus, patching, remote access/ VPN, wireless, encryption; physical and environmental security of server rooms (2)", "marks": 2}, {"point": "Backup, business continuity and disaster recovery; incident reporting and response; logging and monitoring; third-party/ vendor security; training and awareness; compliance, audits and sanctions for violations (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2010-case1', 5, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C1Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C1Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C1Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Khephen Company invoices
Khephen Company deals in hardware trading. The company supplies different hardware items depending on orders received from customers. Invoices are sent to customers for clearing payment after supplying the items in the order to the customers.
The company currently manages the information in a spreadsheet. A sample of the spreadsheet is shown below (columns: Invoice no | Date | Customer name | Customer address | Item ID | Item description | Item quantity | Item price | Total item price | Total order price):
125 | 2/3/2010 | Tashi | Changangkha | T400 | Laptop | 1 | Nu. 40,000 | Nu. 40,000 | Nu. 44,100
(blank) | (blank) | (blank) | (blank) | A89 | Adaptor | 4 | Nu. 400 | Nu. 1,600 | Nu. 44,100
(blank) | (blank) | (blank) | (blank) | U21 | USB Drive | 5 | Nu. 500 | Nu. 2,500 | Nu. 44,100
126 | 5/4/2010 | Pema | Motithang | PC755 | Dell Desktop | 1 | Nu. 25,000 | Nu. 25,000 | Nu. 75,000
(blank) | (blank) | (blank) | (blank) | M25 | Mobile Phone | 5 | Nu. 10,000 | Nu. 50,000 | Nu. 75,000
The company has realised that the current approach of information management will not be sustainable and efficient as the spreadsheet becomes larger. The company has decided to use a software solution that supports Relational Database Management capability.
Based on the case given above, provide clear and concise solutions to the following questions.

1. State three possible problems that the company may face if it continues to use the old approach of information management using spreadsheets. (10 marks)', '1. Data redundancy: the invoice number, date, customer name and address, and the item descriptions and prices are typed again and again (the total order price is repeated on every line). As the sheet grows it wastes space and effort and multiplies typing errors.
2. Inconsistency and anomalies: if Tashi moves house, her address must be changed in every row - missing one gives conflicting data (update anomaly); a new product or customer cannot be recorded until an order is placed (insertion anomaly); deleting invoice 126 would also delete the only record of the Dell Desktop and of the customer Pema (deletion anomaly). Totals stored as values can disagree with the item lines.
3. Poor control, sharing and reporting: a spreadsheet has weak validation and no referential integrity, only one person can safely edit it at a time, access cannot be controlled per user, and answering questions such as ''total sales of USB drives this year'' or ''unpaid invoices by customer'' becomes slow and error-prone as the file grows; a damaged or lost file can lose all the records.
(Each problem explained with an example from the table.)', null, '[{"point": "Redundancy: customer name/ address, invoice data and item description/ price repeated in many rows - wasted space, typing errors (3-4)", "marks": 3}, {"point": "Anomalies and inconsistency: update anomaly (an address or price changed in one row but not others), insertion anomaly (a new item or customer cannot be stored without an order), deletion anomaly (deleting an invoice loses the customer/ item) (4)", "marks": 4}, {"point": "Other: no integrity checks or validation, poor multi-user access and security, hard to query and report as the file grows, risk of data loss, derived totals stored and can go wrong (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2010-case2', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Khephen Company invoices
Khephen Company deals in hardware trading. The company supplies different hardware items depending on orders received from customers. Invoices are sent to customers for clearing payment after supplying the items in the order to the customers.
The company currently manages the information in a spreadsheet. A sample of the spreadsheet is shown below (columns: Invoice no | Date | Customer name | Customer address | Item ID | Item description | Item quantity | Item price | Total item price | Total order price):
125 | 2/3/2010 | Tashi | Changangkha | T400 | Laptop | 1 | Nu. 40,000 | Nu. 40,000 | Nu. 44,100
(blank) | (blank) | (blank) | (blank) | A89 | Adaptor | 4 | Nu. 400 | Nu. 1,600 | Nu. 44,100
(blank) | (blank) | (blank) | (blank) | U21 | USB Drive | 5 | Nu. 500 | Nu. 2,500 | Nu. 44,100
126 | 5/4/2010 | Pema | Motithang | PC755 | Dell Desktop | 1 | Nu. 25,000 | Nu. 25,000 | Nu. 75,000
(blank) | (blank) | (blank) | (blank) | M25 | Mobile Phone | 5 | Nu. 10,000 | Nu. 50,000 | Nu. 75,000
The company has realised that the current approach of information management will not be sustainable and efficient as the spreadsheet becomes larger. The company has decided to use a software solution that supports Relational Database Management capability.
Based on the case given above, provide clear and concise solutions to the following questions.

2. Provide an E-R model of the new solution as the company switches operation from spreadsheet to RDBMS. In the E-R model, clearly identify all the attributes, relationships and their cardinalities. (10 marks)', 'Entities and attributes (keys underlined in the drawing):
- CUSTOMER: customer_id (primary key, added because names are not unique), customer_name, customer_address.
- INVOICE (order): invoice_no (primary key), invoice_date; total_order_price is a derived attribute (sum of its line totals).
- ITEM: item_id (primary key, e.g. T400), item_description, item_price (current unit price).
Relationships and cardinalities:
- CUSTOMER - PLACES - INVOICE: one-to-many (1:N). A customer can have many invoices; each invoice belongs to exactly one customer (total participation of INVOICE).
- INVOICE - CONTAINS - ITEM: many-to-many (M:N). An invoice lists one or more items; an item can appear on many invoices. The relationship has the attribute quantity (and the unit price charged at the time of sale); total_item_price = quantity x price is derived. In the diagram it may be drawn as an associative entity INVOICE_LINE (invoice_no, item_id, quantity, unit_price) with 1:N links to INVOICE and to ITEM.
The drawing shows rectangles for entities, ovals for attributes (dashed ovals for derived totals), diamonds for relationships, with 1, N and M marked on the lines.', null, '[{"point": "Entities: CUSTOMER (customer_id, name, address), INVOICE/ ORDER (invoice_no, date, total derived), ITEM/ PRODUCT (item_id, description, unit price) (4)", "marks": 4}, {"point": "Relationships: CUSTOMER places INVOICE 1:N (an invoice has exactly one customer); INVOICE contains ITEM M:N with attributes quantity (and price charged) - shown as an associative entity INVOICE_LINE (4)", "marks": 4}, {"point": "Correct notation: keys underlined, cardinalities and participation shown, derived attributes (line total, order total) marked (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2010-case2', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Khephen Company invoices
Khephen Company deals in hardware trading. The company supplies different hardware items depending on orders received from customers. Invoices are sent to customers for clearing payment after supplying the items in the order to the customers.
The company currently manages the information in a spreadsheet. A sample of the spreadsheet is shown below (columns: Invoice no | Date | Customer name | Customer address | Item ID | Item description | Item quantity | Item price | Total item price | Total order price):
125 | 2/3/2010 | Tashi | Changangkha | T400 | Laptop | 1 | Nu. 40,000 | Nu. 40,000 | Nu. 44,100
(blank) | (blank) | (blank) | (blank) | A89 | Adaptor | 4 | Nu. 400 | Nu. 1,600 | Nu. 44,100
(blank) | (blank) | (blank) | (blank) | U21 | USB Drive | 5 | Nu. 500 | Nu. 2,500 | Nu. 44,100
126 | 5/4/2010 | Pema | Motithang | PC755 | Dell Desktop | 1 | Nu. 25,000 | Nu. 25,000 | Nu. 75,000
(blank) | (blank) | (blank) | (blank) | M25 | Mobile Phone | 5 | Nu. 10,000 | Nu. 50,000 | Nu. 75,000
The company has realised that the current approach of information management will not be sustainable and efficient as the spreadsheet becomes larger. The company has decided to use a software solution that supports Relational Database Management capability.
Based on the case given above, provide clear and concise solutions to the following questions.

3. What Relational Database Management Solution software would you recommend to the company? State the additional resources the company must acquire when migrating the information management from the old spreadsheet system to the one you are recommending. If you make any assumptions, state them clearly. (10 marks)', 'Assumptions: Khephen is a small-to-medium trading company with a few staff using the system at the same time, a limited budget, a few thousand invoices a year and modest in-house ICT skills.
Recommendation: an open-source client-server RDBMS such as MySQL/ MariaDB or PostgreSQL. Reasons: no licence cost, reliable and widely used, supports many users at once, transactions (ACID), referential integrity and SQL reporting, runs on Windows or Linux, and local skills and support are easy to find. (Microsoft SQL Server Express is a free alternative in a Windows setting; MS Access suits only a single user or very small office.)
Additional resources needed for the migration:
- Hardware and network: a server (or a hosted/ cloud database), client PCs on a small LAN, UPS and backup storage.
- Software: the RDBMS, an operating system, and a front-end application with forms for customers, items and invoices and reports (invoice printing, sales and payment reports) - developed in-house or by a vendor (e.g. a web application in PHP/ Java), or an off-the-shelf accounting/ inventory package using the database.
- People: a database designer/ developer for the design (questions 2 and 5) and the application, a person to act as database administrator (backups, users, security), and training for the staff who will use it.
- Data migration: cleaning the spreadsheet (filling the blank invoice cells, standardising names and IDs), mapping columns to the new tables and importing and checking the data.
- Time and budget for development, testing and parallel running before the spreadsheet is retired.', null, '[{"point": "A suitable RDBMS named and justified for a small trading company: e.g. MySQL/ MariaDB or PostgreSQL (free, reliable, multi-user) or Microsoft SQL Server Express/ Access for very small use; assumptions stated (size, users, budget, skills) (4)", "marks": 4}, {"point": "Additional resources: server or hosting, network, licences if any, a front-end application (invoice entry, reports) developed or bought, backup media/ UPS (3)", "marks": 3}, {"point": "People and process: database design and data migration (cleaning and importing the spreadsheet), training of staff, a database administrator/ developer or vendor support, time and budget (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2010-case2', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Khephen Company invoices
Khephen Company deals in hardware trading. The company supplies different hardware items depending on orders received from customers. Invoices are sent to customers for clearing payment after supplying the items in the order to the customers.
The company currently manages the information in a spreadsheet. A sample of the spreadsheet is shown below (columns: Invoice no | Date | Customer name | Customer address | Item ID | Item description | Item quantity | Item price | Total item price | Total order price):
125 | 2/3/2010 | Tashi | Changangkha | T400 | Laptop | 1 | Nu. 40,000 | Nu. 40,000 | Nu. 44,100
(blank) | (blank) | (blank) | (blank) | A89 | Adaptor | 4 | Nu. 400 | Nu. 1,600 | Nu. 44,100
(blank) | (blank) | (blank) | (blank) | U21 | USB Drive | 5 | Nu. 500 | Nu. 2,500 | Nu. 44,100
126 | 5/4/2010 | Pema | Motithang | PC755 | Dell Desktop | 1 | Nu. 25,000 | Nu. 25,000 | Nu. 75,000
(blank) | (blank) | (blank) | (blank) | M25 | Mobile Phone | 5 | Nu. 10,000 | Nu. 50,000 | Nu. 75,000
The company has realised that the current approach of information management will not be sustainable and efficient as the spreadsheet becomes larger. The company has decided to use a software solution that supports Relational Database Management capability.
Based on the case given above, provide clear and concise solutions to the following questions.

4. What is normalisation in an RDBMS? What are some of the advantages and disadvantages of normalising relations in a database design? (10 marks)', 'Normalisation is the process of organising the attributes of a database into well-structured relations, based on functional dependencies, so that each fact is stored once. It proceeds through normal forms: 1NF (atomic values, no repeating groups), 2NF (no partial dependency of a non-key attribute on part of a composite key), 3NF (no transitive dependency of a non-key attribute on another non-key attribute), and higher forms such as BCNF. Tables that break a rule are decomposed into smaller tables linked by keys, without losing information.
Advantages:
- Removes redundancy, so storage is saved and data are entered once.
- Prevents insertion, update and deletion anomalies, keeping the data consistent.
- Improves data integrity through keys and constraints.
- Makes the database easier to maintain and extend; changes affect one place.
- Smaller tables give faster updates and inserts.
Disadvantages:
- More tables, so queries need joins, which can slow down complex queries and reports.
- Queries and design are more complex for developers and users.
- Over-normalisation can hurt performance; reporting systems and data warehouses are often deliberately denormalised for speed.', null, '[{"point": "Definition: a step-by-step process of organising tables (using functional dependencies and normal forms 1NF, 2NF, 3NF, BCNF) to remove redundancy and anomalies by splitting tables (3)", "marks": 3}, {"point": "Advantages: less redundancy and storage, no update/ insert/ delete anomalies, consistency and integrity, easier maintenance, flexible design (4)", "marks": 4}, {"point": "Disadvantages: more tables and joins, slower complex queries/ reports, more complex design and queries, sometimes denormalised for reporting/ data warehousing (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2010-case2', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: Khephen Company invoices
Khephen Company deals in hardware trading. The company supplies different hardware items depending on orders received from customers. Invoices are sent to customers for clearing payment after supplying the items in the order to the customers.
The company currently manages the information in a spreadsheet. A sample of the spreadsheet is shown below (columns: Invoice no | Date | Customer name | Customer address | Item ID | Item description | Item quantity | Item price | Total item price | Total order price):
125 | 2/3/2010 | Tashi | Changangkha | T400 | Laptop | 1 | Nu. 40,000 | Nu. 40,000 | Nu. 44,100
(blank) | (blank) | (blank) | (blank) | A89 | Adaptor | 4 | Nu. 400 | Nu. 1,600 | Nu. 44,100
(blank) | (blank) | (blank) | (blank) | U21 | USB Drive | 5 | Nu. 500 | Nu. 2,500 | Nu. 44,100
126 | 5/4/2010 | Pema | Motithang | PC755 | Dell Desktop | 1 | Nu. 25,000 | Nu. 25,000 | Nu. 75,000
(blank) | (blank) | (blank) | (blank) | M25 | Mobile Phone | 5 | Nu. 10,000 | Nu. 50,000 | Nu. 75,000
The company has realised that the current approach of information management will not be sustainable and efficient as the spreadsheet becomes larger. The company has decided to use a software solution that supports Relational Database Management capability.
Based on the case given above, provide clear and concise solutions to the following questions.

5. From your E-R model, construct the relational database tables. Your final database table construct must be in Third Normal Form. Clearly explain how the final table structures fulfil the Third Normal Form requirement. (10 marks)', 'Tables (primary keys marked PK, foreign keys FK):
CUSTOMER (customer_id PK, customer_name, customer_address) - e.g. (C01, Tashi, Changangkha), (C02, Pema, Motithang)
ITEM (item_id PK, item_description, unit_price) - e.g. (T400, Laptop, 40000), (A89, Adaptor, 400), (U21, USB Drive, 500), (PC755, Dell Desktop, 25000), (M25, Mobile Phone, 10000)
INVOICE (invoice_no PK, invoice_date, customer_id FK -> CUSTOMER) - e.g. (125, 2/3/2010, C01), (126, 5/4/2010, C02)
INVOICE_LINE (invoice_no FK -> INVOICE, item_id FK -> ITEM, quantity, unit_price_charged; PK (invoice_no, item_id)) - e.g. (125, T400, 1, 40000), (125, A89, 4, 400), (125, U21, 5, 500), (126, PC755, 1, 25000), (126, M25, 5, 10000)
Total item price (quantity x price) and total order price (sum of the lines, e.g. 44,100 for invoice 125) are derived and calculated by queries, not stored.
How the design meets 3NF:
- 1NF: every cell holds one atomic value and every row is identified by its primary key; the repeating groups of items within an invoice and the blank cells of the spreadsheet are gone (each item line is a row of INVOICE_LINE).
- 2NF: in INVOICE_LINE, the only table with a composite key, quantity and unit_price_charged depend on the whole key (invoice_no, item_id); attributes that depended on only part of the key - invoice date and customer (on invoice_no) and description and current price (on item_id) - were moved to INVOICE and ITEM.
- 3NF: there are no transitive dependencies. In the spreadsheet, customer name and address depended on the customer, which depended on the invoice (invoice_no -> customer -> address); now they are stored once in CUSTOMER and reached through the foreign key. Item description depends only on item_id in ITEM. Derived totals, which depend on other non-key values, are not stored. Every non-key attribute therefore depends on the key, the whole key and nothing but the key.
(The unit price charged is kept in INVOICE_LINE so that later price changes in ITEM do not alter old invoices.)', null, '[{"point": "Tables with keys: CUSTOMER(customer_id PK, name, address); INVOICE(invoice_no PK, invoice_date, customer_id FK); ITEM(item_id PK, description, unit_price); INVOICE_LINE(invoice_no FK, item_id FK, quantity, unit_price_charged; PK (invoice_no, item_id)) (4)", "marks": 4}, {"point": "Sample rows from the case shown in the tables (e.g. invoice 125 - T400 x1, A89 x4, U21 x5) (1)", "marks": 1}, {"point": "1NF: atomic values, no repeating groups or blank cells; 2NF: in INVOICE_LINE quantity depends on the whole key; customer and item details moved out (2)", "marks": 2}, {"point": "3NF: no transitive dependencies - customer name/ address depend only on customer_id, not on invoice_no; description/ price only on item_id; derived totals not stored (computed by query) (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 10,
    1080, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "source": {"title": "BCSE 2010 Main Examination, Technical Paper III, IT 3 Years", "year": 2010, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2010-case2', 5, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2010 from me_q where key = 'C2Q5' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 6.0, 1 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 2.5, 2 from me_q where key = 'C2Q5';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.5, 3 from me_q where key = 'C2Q5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is a software development life cycle (process) model?', null, 'The spiral model (like the waterfall, V-model and agile models) is an SDLC process model; a Gantt chart is a scheduling tool, and DFDs and decision tables are analysis tools.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Spiral model', true, 1), ('B', 'Decision table', false, 2), ('C', 'Data flow diagram', false, 3), ('D', 'Gantt chart', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In a UML class diagram, inheritance (generalisation) is shown by', null, 'Generalisation is a solid line ending in a hollow triangle at the parent (superclass); a filled diamond is composition, a plain line is an association, and a dashed arrow is a dependency.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'A plain line with multiplicities at both ends', false, 1), ('B', 'A dashed line with an open arrowhead pointing to the subclass', false, 2), ('C', 'A solid line with a hollow triangular arrowhead pointing to the superclass', true, 3), ('D', 'A line with a filled diamond at the whole (container) class', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT a feature of object-oriented programming?', null, 'The main OOP features are encapsulation, abstraction, inheritance and polymorphism; goto jumps belong to unstructured programming.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2010 (IT 3 Years), batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N3', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Encapsulation', false, 1), ('B', 'Polymorphism', false, 2), ('C', 'Unconditional jumps with goto statements', true, 3), ('D', 'Inheritance', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N3';
commit;

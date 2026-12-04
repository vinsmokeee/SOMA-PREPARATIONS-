-- ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1: ME questions loaded as drafts (awaiting review) for /admin/ai/review.
begin;
create temp table me_q (key text primary key, id uuid not null) on commit drop;
insert into public.topics (subject_id, slug, name) select (select id from public.subjects where slug = 'subject-specialisation'), 'ict', 'ICT' on conflict (subject_id, slug) do nothing;
do $$ begin if (select id from public.specialisations where code = 'ict') is null then raise exception 'unknown specialisation ict'; end if; end $$;
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is the correct order of layers in the OSI model?', null, 'Top to bottom the OSI layers are Application, Presentation, Session, Transport, Network, Data Link and Physical.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M1' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Presentation, Session, Transport, Physical, Application, UDP, Network', false, 1), ('B', 'Sockets Layer, Internet Layer, Communications Layer, Application Layer', false, 2), ('C', 'Application, Presentation, Session, Transport, Network, Data Link, Physical', true, 3), ('D', 'Physical, Transport, Data Link, Presentation, Application, Internet', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The ______ layer has the Media Access Control (MAC) and Logical Link Control (LLC) sublayers.', null, 'IEEE divides the data link layer into the MAC sublayer (media access, MAC addresses) and the LLC sublayer (link to the network layer).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M2' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Transport', false, 1), ('B', 'Presentation', false, 2), ('C', 'Internet', false, 3), ('D', 'Data Link', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Transmission Control Protocol of the Internet Protocol Suite is a', null, 'TCP sets up a connection (three-way handshake) before sending data and delivers it reliably and in order.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M3' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Data encryption standard', false, 1), ('B', 'Connectionless protocol', false, 2), ('C', 'Connection-oriented protocol', true, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'UDP can be used for all of the following EXCEPT', null, 'Database updates need every byte delivered correctly, so they use TCP; VoIP, video calls and webcams tolerate loss and use UDP.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M4' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Video conference', false, 1), ('B', 'Updating a staff profile over the Internet to a backend database', true, 2), ('C', 'Viewing someone on a webcam over the Internet', false, 3), ('D', 'Voice over IP', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '10.10.1.2 is a ______ private IP address.', null, '10.0.0.0/8 is the class A private range (RFC 1918); class D is multicast and class E experimental.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M5', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M5' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Class A', true, 1), ('B', 'Class D', false, 2), ('C', 'Class B', false, 3), ('D', 'Class E', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M5';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT true about the Waterfall model of software engineering?', null, 'The Waterfall model is linear and sequential, not iterative; its phases have clear completion criteria and it resists going back.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M6', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M6' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'The completeness criteria of every SDLC stage are clearly defined', false, 1), ('B', 'It is an iterative model', true, 2), ('C', 'It is not a flexible model', false, 3), ('D', 'It discourages revisiting and revising any prior phase once it is complete', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M6';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '''Implementation'' is the SDLC phase during which', null, 'In the implementation (coding) phase the design is turned into program code.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M7', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M7' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Software gets used by end users', false, 1), ('B', 'Software is tested for defects', false, 2), ('C', 'Software engineers program the software', true, 3), ('D', 'The software development work is presented to the company boss', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M7';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The Software Requirements Specification (SRS) is an artifact produced to document', null, 'The SRS records the functional and non-functional requirements found during requirements analysis.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M8', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M8' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'User acceptance testing', false, 1), ('B', 'Requirements analysis', true, 2), ('C', 'Software deployment', false, 3), ('D', 'Implementation and coding', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M8';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which of the following is NOT true about white box testing?', null, 'White box testing checks the code that exists; it cannot reveal requirements that were never implemented (black box testing against the specification does that).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M9', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M9' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'It tests the internal workings of an application', false, 1), ('B', 'It tests all conditional statements in a function', false, 2), ('C', 'It can uncover all missing requirements', true, 3), ('D', 'It can be used in unit testing to test paths within a unit', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M9';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Regression testing of software is done to', null, 'Regression testing re-runs earlier tests after a change or bug fix to make sure nothing that worked before has broken.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M10', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M10' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Ensure that a change in the program, after fixing a bug, did not result in any new bugs', true, 1), ('B', 'Ensure that the software development is completed on time', false, 2), ('C', 'Find out the stress threshold of the software', false, 3), ('D', 'None of the above', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M10';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Object-oriented programming is a', null, 'OOP is a programming paradigm that models a problem as interacting objects (with data and behaviour), as in real life; it is not itself a language.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M11', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M11' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'High-level programming language', false, 1), ('B', 'Procedural programming language', false, 2), ('C', 'Programming paradigm that simulates real-life scenarios', true, 3), ('D', 'Low-level programming language', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M11';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The following code snippet is a case of:
public class Car { }
public class Alto : Car { }', null, 'Alto : Car means class Alto derives from (inherits) Car.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M13', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M13' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Early binding', false, 1), ('B', 'None of the above', false, 2), ('C', 'Polymorphism', false, 3), ('D', 'Inheritance', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M13';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The following code snippet is a case of:
public class ErrorLog {
    public void DisplayError(Exception e) { }
    public bool DisplayError(Exception e, string errorMessage) { }
}', null, 'Two methods with the same name in one class but different parameter lists: method overloading.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M14', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M14' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Method overloading', true, 1), ('B', 'Method overriding', false, 2), ('C', 'Operator overloading', false, 3), ('D', 'Inheritance', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M14';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Data Definition Language (DDL) does all of the following EXCEPT', null, 'Retrieving data (SELECT) is data manipulation/ query language; DDL creates and alters structures, constraints and authorisation details.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M15', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M15' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Define integrity constraints on various tables', false, 1), ('B', 'Retrieve information from the database', true, 2), ('C', 'Define security and authorization information of each table', false, 3), ('D', 'Create tables, files, databases and data dictionaries', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M15';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'When every non-key column of a relation in a relational database is non-transitively and fully dependent upon its primary key, the relation is said to be in', null, 'Full functional dependency on the key gives 2NF, and no transitive dependency gives 3NF.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M16', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M16' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '3NF', true, 1), ('B', 'None of the above', false, 2), ('C', '1NF', false, 3), ('D', 'Boyce-Codd normal form', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M16';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A ______ in a SQL query outputs ONLY the matching records of its input tables in the resulting table.', null, 'An inner join returns only the rows that match in both tables; outer joins also keep unmatched rows.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M19', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M19' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Right outer join', false, 1), ('B', 'Left outer join', false, 2), ('C', 'Circular join', false, 3), ('D', 'Inner join', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M19';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'XML stands for', null, 'XML is the eXtensible Markup Language.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M20', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M20' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'External markup link', false, 1), ('B', 'Extensible markup language', true, 2), ('C', 'Exactly marked language', false, 3), ('D', 'External mail language', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M20';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'A server on a local area network that caches web pages, filters web traffic and relays requests to external web services on behalf of client systems is called a', null, 'A proxy server acts for clients: it forwards their requests, caches pages and filters traffic.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M21', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M21' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Proxy server', true, 1), ('B', 'Backup server', false, 2), ('C', 'Web server', false, 3), ('D', 'Database server', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M21';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', '______ is a way of IT service delivery whereby shared hardware and software resources are made available as services on the Internet, providing access to advanced software applications and high-end networks of server computers. (Hint: Amazon EC2 and Google Apps)', null, 'Cloud computing delivers shared computing resources (IaaS, PaaS, SaaS) as services over the Internet, e.g. Amazon EC2 and Google Apps.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M22', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M22' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'All of the above', false, 1), ('B', 'Joint computing', false, 2), ('C', 'Cloud computing', true, 3), ('D', 'Sun computing', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M22';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'MVC architecture in system development stands for', null, 'MVC = Model-View-Controller: the model holds data and logic, the view shows it and the controller handles input.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M23', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M23' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'None of the above', false, 1), ('B', 'Middle View Component', false, 2), ('C', 'Minimum View Control', false, 3), ('D', 'Model View Controller', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M23';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In the OSI model, HTTP is an example of a layer ______ protocol.', null, 'HTTP is an application-layer protocol: layer 7 of the OSI model.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M24', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M24' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '2', false, 1), ('B', '7', true, 2), ('C', '5', false, 3), ('D', '4', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M24';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'The default port number for the Simple Mail Transfer Protocol (SMTP) is', null, 'SMTP uses TCP port 25 (587 for client submission); 110 is POP3.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M25', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M25' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '25', true, 1), ('B', '110', false, 2), ('C', '2030', false, 3), ('D', '450', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M25';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In which gate is the output LOW whenever one or more inputs are zero?', null, 'An AND gate outputs 1 only when all inputs are 1, so any 0 input gives a LOW output.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M28', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M28' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'OR gate', false, 1), ('B', 'NAND gate', false, 2), ('C', 'AND gate', true, 3), ('D', 'XOR gate', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M28';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which header file should be included to use functions like malloc() and calloc() in C?', null, 'malloc(), calloc(), realloc() and free() are declared in the standard header <stdlib.h>.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M29', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M29' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '<stdlib.h>', true, 1), ('B', '<math.h>', false, 2), ('C', '<malloc.h>', false, 3), ('D', '<stdio.h>', false, 4)) as v(label, body, ok, pos) where me_q.key = 'M29';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'How many times does the word "happy" get printed by the following C program?
#include <stdio.h>
int main()
{
    int x;
    for (x = -1; x <= 10; x++)
    {
        if (x < 5)
            continue;
        else
            break;
        printf("happy");
    }
    return 0;
}', null, 'For x = -1 to 4 ''continue'' skips the rest; at x = 5 ''break'' leaves the loop before printf, so ''happy'' is never printed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'M30', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'M30' on conflict do nothing;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', '4', false, 1), ('B', '11', false, 2), ('C', 'Infinite', false, 3), ('D', '0', true, 4)) as v(label, body, ok, pos) where me_q.key = 'M30';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 1. Answer the following on web services.
a) What is a web service? (2 marks)
b) Explain the use of web services with the help of an example. (3 marks)', 'a) A web service is a software function made available over a network (normally the Internet, using HTTP/ HTTPS) through a standard, platform-independent interface, so that one application can call another and exchange data machine-to-machine. Classic (SOAP) web services describe their interface in WSDL, exchange XML messages in SOAP envelopes and can be listed in UDDI registries; RESTful web services expose resources through URLs and usually exchange JSON.
b) Uses: they let systems written in different languages and running on different platforms work together (interoperability); a function written once can be reused by many applications; and organisations can integrate their systems without sharing databases directly.
Example: a census (citizen-ID) office exposes a web service GetCitizenDetails(CID). The licensing system of another ministry sends a request with the CID over HTTPS and receives the person''s name, date of birth and address in XML/ JSON, so the officer does not retype the data and the details are always up to date. Other examples: an online shop calling a bank''s payment-gateway service, or a website showing exchange rates from a central bank''s service.', null, '[{"point": "a) A software component/ application function made available over the network (HTTP) through a standard interface, so that different applications on different platforms can exchange data machine-to-machine; SOAP/ WSDL/ UDDI with XML or REST with JSON (2)", "marks": 2}, {"point": "b) Uses: interoperability between systems in different languages/ platforms, reuse of services, integration of government/ business systems (1)", "marks": 1}, {"point": "b) A clear example described with request and response, e.g. a payment gateway, a citizen-ID verification service called by other agencies'' systems, a weather or exchange-rate service (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2011-part2', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 2. Answer the following on stored procedures, using the tables below.
Employee (CID, Name, Age, Gender): (001, Dorji, 23, Male); (002, Pema, 25, Female); (003, Dorji, 56, Male)
Payment (CID, Payment, Date): (001, 2000, 01/02/2001); (001, 2000, 01/03/2001); (002, 3000, 01/02/2001); (002, 3000, 01/03/2001); (001, 2000, 01/02/2009); (002, 2000, 01/02/2008)
a) What is a stored procedure in a database? (1 mark)
b) Write a stored procedure that accepts CID as a parameter and lists the names of employees with the sum of payments made in the year 2001. (4 marks)', 'a) A stored procedure is a named group of SQL statements (with optional parameters, variables and control flow) that is compiled and stored in the database and run by calling its name. It reduces network traffic, can be reused by many applications, improves security (users get EXECUTE rights instead of table rights) and keeps business logic in one place.
b) (MySQL syntax; Date is quoted because it is a keyword)
DELIMITER //
CREATE PROCEDURE GetPayments2001 (IN p_cid CHAR(3))
BEGIN
  SELECT e.Name, SUM(p.Payment) AS Total_2001
  FROM Employee e
  JOIN Payment p ON p.CID = e.CID
  WHERE e.CID = p_cid
    AND YEAR(p.`Date`) = 2001
  GROUP BY e.CID, e.Name;
END //
DELIMITER ;
CALL GetPayments2001(''001'');   -- returns Dorji, 4000 (''002'' returns Pema, 6000)
(SQL Server equivalent: CREATE PROCEDURE GetPayments2001 @cid CHAR(3) AS SELECT e.Name, SUM(p.Payment) AS Total_2001 FROM Employee e JOIN Payment p ON p.CID = e.CID WHERE e.CID = @cid AND YEAR(p.[Date]) = 2001 GROUP BY e.CID, e.Name; then EXEC GetPayments2001 ''001'';)', null, '[{"point": "a) A named, precompiled set of SQL statements stored in the database and executed by a call, with parameters (1)", "marks": 1}, {"point": "b) CREATE PROCEDURE with an input parameter for CID (1)", "marks": 1}, {"point": "b) Join (or subquery) of Employee and Payment on CID, filtered by the parameter (1)", "marks": 1}, {"point": "b) Year 2001 filter (YEAR(Date) = 2001 or a date range) (1)", "marks": 1}, {"point": "b) SUM(Payment) with GROUP BY name/ CID; correct syntax and a call example (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2011-part2', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 3. Answer the following on web application architecture.
a) What do you mean by three-tier architecture in web application development? (2 marks)
b) Explain it with the help of a diagram. (3 marks)', 'a) Three-tier architecture divides a web application into three layers that can run on separate machines:
1. Presentation tier - the user interface in the web browser (HTML, CSS, JavaScript), which shows data and collects input.
2. Application (business logic/ middle) tier - the web/ application server (e.g. PHP, Java EE, ASP.NET, Node.js) that processes requests, applies business rules and talks to the database.
3. Data tier - the database server (e.g. MySQL, PostgreSQL, Oracle) that stores and retrieves the data.
Each tier talks only to the next one.
b) Diagram: [Client PC with browser] --HTTP/HTTPS request--> [Web/ application server: business logic] --SQL query--> [Database server] and the results flowing back: database --result set--> application server --HTML/JSON page--> browser. A firewall is often drawn between the Internet and the web server and between the web server and the database.
Advantages: each tier can be developed, changed and scaled separately (e.g. add more web servers); security is better because clients never connect to the database directly; and maintenance and reuse are easier.', null, '[{"point": "a) The application is split into three logical (and often physical) layers: presentation, application/ business logic and data, each with its own role, communicating only with the next layer (2)", "marks": 2}, {"point": "b) Diagram: client browser (presentation: HTML/ CSS/ JS) <-> web/ application server (business logic: PHP, Java, .NET) <-> database server (data: MySQL, Oracle); arrows for HTTP requests/ responses and SQL queries/ results (2)", "marks": 2}, {"point": "b) Advantages: separation of concerns, scalability, security (database not exposed to clients), easier maintenance (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2011-part2', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'short_answer', 'Part II, question 4. Answer the following on the software development life cycle (SDLC).
a) What are the basic stages in a software development life cycle? Explain each of them briefly. (4 marks)
b) Name a few software development models. (1 mark)', 'a) Stages of the SDLC:
1. Planning and feasibility - define the problem, scope, costs and benefits, and decide whether the project is feasible (technical, economic, operational).
2. Requirements analysis - study users'' needs and record functional and non-functional requirements in the Software Requirements Specification (SRS).
3. Design - plan the architecture, modules, database, user interfaces and security (high-level and detailed design).
4. Implementation (coding) - programmers write the code according to the design.
5. Testing - unit, integration, system and user acceptance testing to find and fix defects and check that the requirements are met.
6. Deployment - install the system, convert data, train users and change over (direct, parallel, pilot or phased).
7. Maintenance - correct errors, adapt to changes and improve the system during its life.
b) Models: Waterfall, V-model, iterative and incremental model, spiral model, prototyping model, Rapid Application Development (RAD) and Agile methods such as Scrum.', null, '[{"point": "a) Planning/ feasibility study and requirements analysis (SRS) explained (1)", "marks": 1}, {"point": "a) Design (architecture, database, interface) explained (1)", "marks": 1}, {"point": "a) Implementation/ coding and testing (unit, integration, system, acceptance) explained (1)", "marks": 1}, {"point": "a) Deployment/ installation and maintenance explained (1)", "marks": 1}, {"point": "b) Any three models: Waterfall, V-model, iterative/ incremental, spiral, prototyping, RAD, Agile (Scrum) (1)", "marks": 1}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 5,
    540, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2011-part2', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'S4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'S4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 3.0, 1 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 1.0, 2 from me_q where key = 'S4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 1.0, 3 from me_q where key = 'S4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: ChogJur University database
ChogJur University is a highly reputed medium-sized university of about 10,000 students. The following describes how the university manages its courses. The university offers its courses on a semester system.
The university keeps track of each student''s name, student number, citizenship identity number, current address, phone number, permanent address, date of birth, sex, class (newcomer, old), major department, minor department (if any) and degree programme (B.A., B.S., B.Tech., Ph.D.). Some other applications of the university need to refer to the dzongkhag, gewog and village of the student''s permanent address and to the student''s last name. Both the citizenship identity number and the student number are unique for each student. All students will have at least a major department.
Each department is described by a name, department code, office number and office phone. Both the name and the code have unique values for each department.
Each course has a course name, description, course number, number of credits and offering department. The course number is unique for each course. Courses are broken into different sections.
Each section has an instructor, semester, year, course and section number. The section number distinguishes sections of the same course that are taught during the same semester; its value is an integer (1, 2, 3, ... up to the number of sections taught during each semester).
A grade report must be generated for each student that lists the section, letter grade and numeric grade (0, 1, 2, 3 or 4) for each student and calculates his or her average GPA.
The university plans to develop an online registration system so that overseas students can register online for different courses offered by the departments of the university. However, the university is wary of potential security threats to the database server and does not intend to make the server directly accessible to users over the Internet.

1. What is an Entity Relationship Diagram? Design an Entity Relationship diagram for the above case. Your E-R model must capture all aspects of the given case, such as attributes of entities, relationships and their cardinalities, multi-valued attributes, derived attributes, etc. (12 marks)', 'An Entity Relationship Diagram (ERD) is a graphical model of the data of a system: it shows the entities (things about which data are stored), their attributes, the relationships between entities and the cardinality/ participation constraints. It is drawn in the design phase and later mapped to tables.
Entities and attributes (keys underlined in the drawing):
- STUDENT: student_no (key), cid (unique, alternate key), name (composite: first_name, last_name), current_address, permanent_address (composite: village, gewog, dzongkhag), phone (multi-valued if a student has several numbers), date_of_birth, age (derived from date of birth), sex, class (newcomer/ old), degree_programme, GPA (derived from the grades).
- DEPARTMENT: dept_code (key), dept_name (unique), office_number, office_phone.
- COURSE: course_no (key), course_name, description, credits.
- SECTION: weak entity identified by course_no + semester + year + section_no; attribute instructor.
Relationships:
- STUDENT - MAJORS_IN - DEPARTMENT: many-to-one, total participation of STUDENT (every student has a major).
- STUDENT - MINORS_IN - DEPARTMENT: many-to-one, partial (0 or 1 minor).
- DEPARTMENT - OFFERS - COURSE: one-to-many, total participation of COURSE.
- COURSE - HAS - SECTION: one-to-many identifying relationship (double diamond), SECTION total.
- STUDENT - ENROLS_IN (GRADE_REPORT) - SECTION: many-to-many with attributes letter_grade and numeric_grade (0-4).
Drawing: rectangles for entities (double rectangle for SECTION), ovals for attributes (double oval for multi-valued phone, dashed oval for derived GPA and age, composite ovals for name and address), diamonds for relationships with 1/ N/ M labels and double lines for total participation.', null, '[{"point": "Definition: a diagram of the data model showing entities, attributes, relationships and cardinalities (2)", "marks": 2}, {"point": "Entities with keys and attributes: Student (student_no, CID unique, name composite with last name, permanent address composite dzongkhag/ gewog/ village, current address, phone, DOB, sex, class, degree), Department (code, name unique, office no, office phone), Course (course_no, name, description, credits), Section (weak: section_no, semester, year, instructor) (4)", "marks": 4}, {"point": "Relationships and cardinalities: Student MAJORS IN Department (N:1, total), MINORS IN (N:0..1); Department OFFERS Course (1:N); Course HAS Section (1:N, identifying); Student ENROLS IN/ GRADE Section (M:N with letter grade, numeric grade) (4)", "marks": 4}, {"point": "Special attributes shown: composite (name, address), multi-valued (phone if several), derived (GPA, age), unique keys (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2011-case1', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: ChogJur University database
ChogJur University is a highly reputed medium-sized university of about 10,000 students. The following describes how the university manages its courses. The university offers its courses on a semester system.
The university keeps track of each student''s name, student number, citizenship identity number, current address, phone number, permanent address, date of birth, sex, class (newcomer, old), major department, minor department (if any) and degree programme (B.A., B.S., B.Tech., Ph.D.). Some other applications of the university need to refer to the dzongkhag, gewog and village of the student''s permanent address and to the student''s last name. Both the citizenship identity number and the student number are unique for each student. All students will have at least a major department.
Each department is described by a name, department code, office number and office phone. Both the name and the code have unique values for each department.
Each course has a course name, description, course number, number of credits and offering department. The course number is unique for each course. Courses are broken into different sections.
Each section has an instructor, semester, year, course and section number. The section number distinguishes sections of the same course that are taught during the same semester; its value is an integer (1, 2, 3, ... up to the number of sections taught during each semester).
A grade report must be generated for each student that lists the section, letter grade and numeric grade (0, 1, 2, 3 or 4) for each student and calculates his or her average GPA.
The university plans to develop an online registration system so that overseas students can register online for different courses offered by the departments of the university. However, the university is wary of potential security threats to the database server and does not intend to make the server directly accessible to users over the Internet.

2. What does it mean when a database is said to be in third normal form? Based on your E-R model, design table schemas with appropriate data types for the columns identified. Your table design must be in third normal form. (12 marks)', 'A relation is in third normal form (3NF) when it is in 2NF (atomic values, and no non-key attribute depends on only part of a composite key) and no non-key attribute depends transitively on the key through another non-key attribute - every non-key attribute depends on the key, the whole key and nothing but the key.
Table schemas (PK = primary key, FK = foreign key):
Department (dept_code CHAR(5) PK, dept_name VARCHAR(60) UNIQUE NOT NULL, office_no VARCHAR(10), office_phone VARCHAR(15))
Student (student_no CHAR(10) PK, cid CHAR(11) UNIQUE NOT NULL, first_name VARCHAR(40), last_name VARCHAR(40), current_address VARCHAR(150), perm_village VARCHAR(50), perm_gewog VARCHAR(50), perm_dzongkhag VARCHAR(50), date_of_birth DATE, sex CHAR(1), class VARCHAR(10) CHECK (class IN (''newcomer'',''old'')), degree_programme VARCHAR(10), major_dept CHAR(5) NOT NULL FK -> Department, minor_dept CHAR(5) NULL FK -> Department)
StudentPhone (student_no CHAR(10) FK -> Student, phone VARCHAR(15), PK (student_no, phone)) - only if a student can have several numbers
Course (course_no CHAR(8) PK, course_name VARCHAR(80), description TEXT, credits SMALLINT, dept_code CHAR(5) FK -> Department)
Section (course_no CHAR(8) FK -> Course, semester VARCHAR(10), year SMALLINT, section_no SMALLINT, instructor VARCHAR(60), PK (course_no, semester, year, section_no))
Enrolment (student_no CHAR(10) FK -> Student, course_no, semester, year, section_no (FK -> Section), letter_grade CHAR(2), numeric_grade SMALLINT CHECK (numeric_grade BETWEEN 0 AND 4), PK (student_no, course_no, semester, year, section_no))
The GPA is derived (average of numeric grades, weighted by credits) and is calculated by a query or view, not stored. Each table has only attributes that depend on its whole key, with no transitive dependencies (e.g. department details are not repeated in Student), so the design is in 3NF.', null, '[{"point": "3NF meaning: in 2NF (1NF + no partial dependency on part of a key) and no transitive dependency - every non-key attribute depends on the key, the whole key and nothing but the key (3)", "marks": 3}, {"point": "Tables with keys and data types: Department, Student (with FKs major/ minor dept), StudentPhone (if multi-valued), Course (FK dept), Section (composite key, FK course), Enrolment/ Grade (FK student + section key) (7)", "marks": 7}, {"point": "Derived GPA not stored (computed by query/ view); design justified as 3NF (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2011-case1', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: ChogJur University database
ChogJur University is a highly reputed medium-sized university of about 10,000 students. The following describes how the university manages its courses. The university offers its courses on a semester system.
The university keeps track of each student''s name, student number, citizenship identity number, current address, phone number, permanent address, date of birth, sex, class (newcomer, old), major department, minor department (if any) and degree programme (B.A., B.S., B.Tech., Ph.D.). Some other applications of the university need to refer to the dzongkhag, gewog and village of the student''s permanent address and to the student''s last name. Both the citizenship identity number and the student number are unique for each student. All students will have at least a major department.
Each department is described by a name, department code, office number and office phone. Both the name and the code have unique values for each department.
Each course has a course name, description, course number, number of credits and offering department. The course number is unique for each course. Courses are broken into different sections.
Each section has an instructor, semester, year, course and section number. The section number distinguishes sections of the same course that are taught during the same semester; its value is an integer (1, 2, 3, ... up to the number of sections taught during each semester).
A grade report must be generated for each student that lists the section, letter grade and numeric grade (0, 1, 2, 3 or 4) for each student and calculates his or her average GPA.
The university plans to develop an online registration system so that overseas students can register online for different courses offered by the departments of the university. However, the university is wary of potential security threats to the database server and does not intend to make the server directly accessible to users over the Internet.

3. Answer the following.
(i) What do you mean by data definition language in SQL? Write SQL statements to create any two tables identified in question 2. (6 marks)
(ii) What is a weak entity? Is there any weak entity in your E-R model? (6 marks) (12 marks)', '(i) Data Definition Language (DDL) is the part of SQL used to define and change the structure of the database: CREATE (database, table, view, index), ALTER, DROP and TRUNCATE, together with the constraints (PRIMARY KEY, FOREIGN KEY, UNIQUE, CHECK, NOT NULL).
CREATE TABLE Department (
  dept_code    CHAR(5)     PRIMARY KEY,
  dept_name    VARCHAR(60) NOT NULL UNIQUE,
  office_no    VARCHAR(10),
  office_phone VARCHAR(15)
);
CREATE TABLE Section (
  course_no  CHAR(8)     NOT NULL REFERENCES Course(course_no),
  semester   VARCHAR(10) NOT NULL,
  year       SMALLINT    NOT NULL,
  section_no SMALLINT    NOT NULL CHECK (section_no >= 1),
  instructor VARCHAR(60),
  PRIMARY KEY (course_no, semester, year, section_no)
);
(ii) A weak entity is an entity that cannot be uniquely identified by its own attributes. It depends on an owner (strong) entity through an identifying relationship; its key is the owner''s key plus its own partial key (discriminator), and it has total participation in that relationship. It is drawn as a double rectangle with a double diamond.
Yes - SECTION is a weak entity in this model: a section number (1, 2, 3, ...) only distinguishes sections of the same course in the same semester and year, so a section is identified by course_no + semester + year + section_no, and a section cannot exist without its course.', null, '[{"point": "(i) DDL: the part of SQL that defines and changes database structures - CREATE, ALTER, DROP, TRUNCATE, constraints (2)", "marks": 2}, {"point": "(i) Two correct CREATE TABLE statements with data types, PRIMARY KEY, FOREIGN KEY/ UNIQUE/ CHECK constraints (4)", "marks": 4}, {"point": "(ii) Weak entity: cannot be identified by its own attributes; depends on an owner entity through an identifying relationship, key = owner''s key + partial key; total participation (3)", "marks": 3}, {"point": "(ii) Yes: SECTION (identified by course_no + semester + year + section_no), with reason; (StudentPhone/ Enrolment may also be argued) (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2011-case1', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C1Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case I: ChogJur University database
ChogJur University is a highly reputed medium-sized university of about 10,000 students. The following describes how the university manages its courses. The university offers its courses on a semester system.
The university keeps track of each student''s name, student number, citizenship identity number, current address, phone number, permanent address, date of birth, sex, class (newcomer, old), major department, minor department (if any) and degree programme (B.A., B.S., B.Tech., Ph.D.). Some other applications of the university need to refer to the dzongkhag, gewog and village of the student''s permanent address and to the student''s last name. Both the citizenship identity number and the student number are unique for each student. All students will have at least a major department.
Each department is described by a name, department code, office number and office phone. Both the name and the code have unique values for each department.
Each course has a course name, description, course number, number of credits and offering department. The course number is unique for each course. Courses are broken into different sections.
Each section has an instructor, semester, year, course and section number. The section number distinguishes sections of the same course that are taught during the same semester; its value is an integer (1, 2, 3, ... up to the number of sections taught during each semester).
A grade report must be generated for each student that lists the section, letter grade and numeric grade (0, 1, 2, 3 or 4) for each student and calculates his or her average GPA.
The university plans to develop an online registration system so that overseas students can register online for different courses offered by the departments of the university. However, the university is wary of potential security threats to the database server and does not intend to make the server directly accessible to users over the Internet.

4. Answer the following.
(i) What RDBMS solution will you use to implement the ChogJur University database, and why? Explain how you will design the system for the online course registration functionality, and mention the software tools you will use to develop it. (7 marks)
(ii) How can you share the university database information on the online registration page without exposing the physical database server on the Internet? Explain with the help of a diagram. (7 marks) (14 marks)', '(i) RDBMS: PostgreSQL (or MySQL with InnoDB) - free and open source, full ACID transactions, foreign keys and CHECK constraints for the grade and section rules, good security (roles, encryption), proven scalability for 10,000 students, and wide skills and community support. (Oracle or Microsoft SQL Server are also suitable if the university already has licences and support.)
Design of the online registration function (a three-tier web application):
- Students (including overseas students) create an account or log in securely (HTTPS, strong passwords, e-mail verification).
- They browse the course catalogue and the sections offered for the semester (course, credits, instructor, timetable, seats).
- They select sections; the system checks prerequisites, timetable clashes, credit limits and available seats, then saves the enrolment in a transaction and sends a confirmation (and fee/ payment details).
- Staff use an admin module to open/ close registration, manage sections and approve requests; reports list enrolments per section.
Tools: PHP (Laravel) or Java (Spring) or ASP.NET or Python (Django) for the application; Apache/ Nginx (or IIS) web server; HTML5, CSS and JavaScript for the interface; an IDE such as VS Code/ Eclipse, Git for version control, and a test environment.
(ii) Use a three-tier architecture with a demilitarised zone (DMZ):
Internet users -> firewall -> web/ application server in the DMZ (HTTPS, port 443 only) -> internal firewall -> database server on the university''s internal network.
The database server has a private IP address and is not reachable from the Internet; the internal firewall allows connections to the database port (e.g. 5432/ 3306) only from the application server. The application connects with a least-privilege account and uses parameterised queries or stored procedures (no SQL injection), and only the data needed are shown on the registration page. Alternatively the application calls a web service/ API on the inside, or reads from a replicated read-only copy.
Diagram: [Student browser] --HTTPS--> [Firewall] --> [Web/ application server (DMZ)] --SQL on internal port--> [Internal firewall] --> [Database server (internal LAN)].', null, '[{"point": "(i) RDBMS named with reasons (e.g. PostgreSQL/ MySQL: free, ACID, foreign keys, security, scalability, support; or Oracle/ SQL Server with licence) (2)", "marks": 2}, {"point": "(i) Design of online registration: student login/ authentication, course and section catalogue, registration with checks (prerequisites, clashes, seats), confirmation and fee payment, admin functions; three-tier web application (3)", "marks": 3}, {"point": "(i) Tools named: web framework/ language (PHP/ Laravel, Java, ASP.NET, Python/ Django), web server (Apache/ Nginx/ IIS), HTML/ CSS/ JavaScript, IDE, version control (2)", "marks": 2}, {"point": "(ii) Three-tier set-up: web/ application server in a DMZ behind the firewall; database server on the internal network, reachable only from the application server on the database port; users never connect to the database (4)", "marks": 4}, {"point": "(ii) Security measures and a labelled diagram: HTTPS/ TLS, firewall rules, least-privilege DB account, stored procedures/ parameterised queries against SQL injection, optional web services/ API or replicated read-only database (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 14,
    1512, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2011-case1', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C1Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C1Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.5, 1 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.5, 2 from me_q where key = 'C1Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C1Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: ICT infrastructure for Ministry X
Ministry X is a newly established, fairly large ministry with 100-plus employees at the headquarters in the capital city and 250 more employees in the districts. The ministry has the following five departments: Department of Human Resources, Department of Finance, Department of Planning, Department of Revenue Collection and Management, and Services Department.
The ministry is housed in a newly built large building. The ministry plans to establish a strong IT infrastructure. The capital city has a high-speed fibre optic Wide Area Network (WAN) backbone that connects all the other government agencies and corporations. Ministry X will also be connected to the WAN. A local area network (LAN) will be set up with a high-speed dedicated Internet connection.
The Departments of Finance, Revenue Generation and Human Resources will have their own information management systems bought off the shelf from third-party vendors. These systems have to be hosted on the ministry LAN for secure access by registered users (employees of the ministry) stationed in the districts.
Budget proposals from district offices will go to the Department of Finance, and revenue collection information will be updated into the information system of the Department of Revenue Collection. Therefore these two systems require secure connectivity from the district offices. The Human Resource Department system will only be used by HR personnel in the ministry at the headquarters.
The ministry will also have a website hosted to share information with the public, which need not have secure connectivity. All the employees, both in the ministry and the districts, will have an e-mail address with the ministry domain.
The ministry also wants to maintain a redundancy failover system outside the ministry building.
You have been recruited as the IT manager of Ministry X and assigned the task of developing a clear and concise proposal to establish the ICT infrastructure of the ministry, fulfilling the given requirements.

1. List all the network equipment, servers, power supply requirements and other required items from the ISP, such as domain name registration, that may be required in setting up the LAN and that will incur cost to the ministry. Also describe the utility of the network equipment. (12 marks)', 'Network equipment (and its use):
- Core/ distribution switch (layer 3, fibre uplinks): connects all floors, routes between VLANs of the five departments.
- Access switches (PoE) on each floor: connect PCs, printers, IP phones and access points.
- Edge router: connects the ministry to the city WAN and the ISP.
- Firewall/ UTM (with VPN): protects the LAN and the DMZ, filters traffic and terminates VPNs from the districts.
- Wireless access points and controller: Wi-Fi for staff and meeting rooms.
- Structured cabling: Cat6 cables, fibre backbone between floors, patch panels, network racks.
Servers: application servers (or virtualisation hosts) for the Finance, Revenue and HR information systems; database server; mail server; web server in the DMZ; DNS, DHCP and directory/ authentication server (e.g. Active Directory/ LDAP); backup server and storage (NAS/ SAN); antivirus/ update server.
Power and environment: online UPS for the server room and network racks, a standby generator, surge protection and earthing, precision air conditioning and fire protection for the server room.
From the ISP and others: a dedicated Internet leased line with public IP addresses; the WAN connection; registration of the ministry domain (e.g. ministryx.gov.bt) and DNS hosting; SSL/ TLS certificates for the website and the systems; software licences (server OS, database, mail, antivirus); and the off-site failover facility (data-centre space or a hosted site) with a link to it.', null, '[{"point": "Network equipment with their use: core/ distribution switch (L3), access switches (PoE), router/ WAN edge router, firewall/ UTM, wireless access points + controller, structured cabling (Cat6, fibre, patch panels, racks) (5)", "marks": 5}, {"point": "Servers: application servers for the Finance, Revenue and HR systems (or virtualisation hosts), mail server, web server (DMZ), DNS/ DHCP/ directory (AD), backup server/ storage (NAS/ SAN), VPN server (3)", "marks": 3}, {"point": "Power: UPS for servers and network racks, generator, surge protection, server-room air conditioning and earthing (2)", "marks": 2}, {"point": "ISP and other items: dedicated Internet leased line, WAN connection, domain name registration (.gov.bt), public IP addresses, SSL certificates, software licences, off-site failover site/ hosting (2)", "marks": 2}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2011-case2', 1, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q1', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q1' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q1';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: ICT infrastructure for Ministry X
Ministry X is a newly established, fairly large ministry with 100-plus employees at the headquarters in the capital city and 250 more employees in the districts. The ministry has the following five departments: Department of Human Resources, Department of Finance, Department of Planning, Department of Revenue Collection and Management, and Services Department.
The ministry is housed in a newly built large building. The ministry plans to establish a strong IT infrastructure. The capital city has a high-speed fibre optic Wide Area Network (WAN) backbone that connects all the other government agencies and corporations. Ministry X will also be connected to the WAN. A local area network (LAN) will be set up with a high-speed dedicated Internet connection.
The Departments of Finance, Revenue Generation and Human Resources will have their own information management systems bought off the shelf from third-party vendors. These systems have to be hosted on the ministry LAN for secure access by registered users (employees of the ministry) stationed in the districts.
Budget proposals from district offices will go to the Department of Finance, and revenue collection information will be updated into the information system of the Department of Revenue Collection. Therefore these two systems require secure connectivity from the district offices. The Human Resource Department system will only be used by HR personnel in the ministry at the headquarters.
The ministry will also have a website hosted to share information with the public, which need not have secure connectivity. All the employees, both in the ministry and the districts, will have an e-mail address with the ministry domain.
The ministry also wants to maintain a redundancy failover system outside the ministry building.
You have been recruited as the IT manager of Ministry X and assigned the task of developing a clear and concise proposal to establish the ICT infrastructure of the ministry, fulfilling the given requirements.

2. Draw a layout of the local area network, with clear labels, that exhaustively captures the specified requirements of the ministry. The ministry will also be connected to the city Wide Area Network (WAN). What is a WAN? Do we have a WAN set up in Bhutan? (13 marks)', 'Layout (described): Internet (ISP leased line) and city WAN -> edge router -> firewall/ UTM with three zones:
- DMZ: public web server and mail server (and the VPN gateway).
- Server farm (internal): Finance system, Revenue system, HR system, database server, DNS/ DHCP/ directory server, backup server/ storage.
- LAN: layer-3 core switch -> access switches on each floor; VLANs for each department (HR, Finance, Planning, Revenue, Services) and for management, Wi-Fi access points and printers.
- A separate VPN path for district offices (site-to-site or remote access) reaching only the Finance and Revenue systems; the HR system is reachable only from the HR VLAN.
- A link (WAN or leased line) to the off-site failover/ disaster recovery site with replicated servers.
All devices are labelled, with the UPS shown for the server room.
A Wide Area Network (WAN) is a network that covers a large geographical area - a city, a country or more - and links many LANs using leased lines, optical fibre, MPLS or carrier networks; the Internet is the largest WAN.
Yes, Bhutan has a government WAN: the Thimphu Wide Area Network (TWAN) was built to link the ministries and agencies in Thimphu on a fibre backbone, and today the Government Network (GovNet), run by the Government Technology Agency (GovTech), connects government offices across the country over the national fibre backbone (laid along the power grid down to the gewogs).', null, '[{"point": "Labelled layout: ISP/ Internet and WAN links -> edge router -> firewall with DMZ (web, mail servers) -> core switch -> VLANs/ access switches per department/ floor; server farm (Finance, Revenue, HR systems, DNS/ DHCP/ AD, backup); VPN for districts; off-site failover link (7)", "marks": 7}, {"point": "WAN defined: a network covering a large geographical area (city, country), linking LANs through leased lines/ fibre/ MPLS/ public carriers (2)", "marks": 2}, {"point": "Bhutan: yes - the Thimphu Wide Area Network (TWAN) linking government agencies in Thimphu; today the Government Network (GovNet) on the national fibre backbone, run by GovTech (4)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 13,
    1404, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2011-case2', 2, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q2', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q2' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.0, 1 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q2';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q2';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: ICT infrastructure for Ministry X
Ministry X is a newly established, fairly large ministry with 100-plus employees at the headquarters in the capital city and 250 more employees in the districts. The ministry has the following five departments: Department of Human Resources, Department of Finance, Department of Planning, Department of Revenue Collection and Management, and Services Department.
The ministry is housed in a newly built large building. The ministry plans to establish a strong IT infrastructure. The capital city has a high-speed fibre optic Wide Area Network (WAN) backbone that connects all the other government agencies and corporations. Ministry X will also be connected to the WAN. A local area network (LAN) will be set up with a high-speed dedicated Internet connection.
The Departments of Finance, Revenue Generation and Human Resources will have their own information management systems bought off the shelf from third-party vendors. These systems have to be hosted on the ministry LAN for secure access by registered users (employees of the ministry) stationed in the districts.
Budget proposals from district offices will go to the Department of Finance, and revenue collection information will be updated into the information system of the Department of Revenue Collection. Therefore these two systems require secure connectivity from the district offices. The Human Resource Department system will only be used by HR personnel in the ministry at the headquarters.
The ministry will also have a website hosted to share information with the public, which need not have secure connectivity. All the employees, both in the ministry and the districts, will have an e-mail address with the ministry domain.
The ministry also wants to maintain a redundancy failover system outside the ministry building.
You have been recruited as the IT manager of Ministry X and assigned the task of developing a clear and concise proposal to establish the ICT infrastructure of the ministry, fulfilling the given requirements.

3. The ministry will have about 100-plus computers on the LAN. What class of IP addressing scheme would you use, and why? On your network layout diagram, assign the servers and other network equipment appropriate IP addresses. Name the protocol used for automatically assigning IP addresses to systems on a local area network. (12 marks)', 'Choice: private (RFC 1918) addressing with NAT on the firewall. For about 100 computers a class C private network such as 192.168.10.0/24 (254 usable hosts) is enough, but because the ministry will grow and has five departments plus servers, I would use the class B private block 172.16.0.0/16 (or class C networks 192.168.x.0/24) divided into one /24 subnet per VLAN. This gives room for growth, separates departments for security and keeps broadcast domains small; public addresses are needed only for the web and mail servers in the DMZ.
Example plan:
- Servers VLAN 172.16.1.0/24: gateway 172.16.1.1; Finance system 172.16.1.10, Revenue system .11, HR system .12, database .13, DNS/ DHCP/ AD .14, backup .15.
- DMZ 172.16.100.0/24: web server 172.16.100.10, mail server .11 (with public IPs mapped by static NAT).
- Management 172.16.0.0/24: core switch 172.16.0.2, access switches .3-.10, firewall inside interface 172.16.0.1; edge router WAN/ ISP interfaces use the addresses given by the ISP/ WAN.
- Department VLANs: HR 172.16.10.0/24, Finance 172.16.20.0/24, Planning 172.16.30.0/24, Revenue 172.16.40.0/24, Services 172.16.50.0/24 (gateway .1, printers .5-.9 static, PCs from DHCP .50-.250).
Servers, network devices and printers get static addresses; user PCs get addresses automatically.
The protocol is DHCP (Dynamic Host Configuration Protocol): a client broadcasts DHCPDISCOVER, the server offers an address (OFFER), the client requests it (REQUEST) and the server acknowledges (ACK), also giving the subnet mask, gateway and DNS servers for a lease period.', null, '[{"point": "Private addressing chosen with reason: e.g. class C 192.168.x.0/24 per VLAN (254 hosts each, enough for 100+ with growth) or class B 172.16.0.0/16 subnetted / class A 10.0.0.0/8 for many VLANs; NAT on the firewall for Internet access (4)", "marks": 4}, {"point": "Sensible plan of subnets/ VLANs with gateways, and static addresses for servers, router, firewall, switches, printers; DHCP range for PCs (5)", "marks": 5}, {"point": "DHCP (Dynamic Host Configuration Protocol) named (and how it works: DORA) (3)", "marks": 3}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 12,
    1296, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2011-case2', 3, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q3', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q3' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 7.0, 1 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q3';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q3';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'passage', 'Case II: ICT infrastructure for Ministry X
Ministry X is a newly established, fairly large ministry with 100-plus employees at the headquarters in the capital city and 250 more employees in the districts. The ministry has the following five departments: Department of Human Resources, Department of Finance, Department of Planning, Department of Revenue Collection and Management, and Services Department.
The ministry is housed in a newly built large building. The ministry plans to establish a strong IT infrastructure. The capital city has a high-speed fibre optic Wide Area Network (WAN) backbone that connects all the other government agencies and corporations. Ministry X will also be connected to the WAN. A local area network (LAN) will be set up with a high-speed dedicated Internet connection.
The Departments of Finance, Revenue Generation and Human Resources will have their own information management systems bought off the shelf from third-party vendors. These systems have to be hosted on the ministry LAN for secure access by registered users (employees of the ministry) stationed in the districts.
Budget proposals from district offices will go to the Department of Finance, and revenue collection information will be updated into the information system of the Department of Revenue Collection. Therefore these two systems require secure connectivity from the district offices. The Human Resource Department system will only be used by HR personnel in the ministry at the headquarters.
The ministry will also have a website hosted to share information with the public, which need not have secure connectivity. All the employees, both in the ministry and the districts, will have an e-mail address with the ministry domain.
The ministry also wants to maintain a redundancy failover system outside the ministry building.
You have been recruited as the IT manager of Ministry X and assigned the task of developing a clear and concise proposal to establish the ICT infrastructure of the ministry, fulfilling the given requirements.

4. While the ministry website could be hosted for the general public, two other systems need secure access. Provide options for connecting the district offices to the ministry headquarters securely. Explain your options with the help of diagrams. (13 marks)', 'Option 1 - Site-to-site IPsec VPN over the Internet: each district office has a router/ firewall with an Internet connection; an encrypted IPsec tunnel is set up permanently to the firewall/ VPN gateway at headquarters. All users in the district office reach the Finance and Revenue systems as if on the LAN. Low cost, strong encryption; depends on Internet quality.
Diagram: [District LAN] - [District router/ firewall] - Internet - (IPsec tunnel) - [HQ firewall/ VPN gateway] - [Server VLAN: Finance, Revenue].
Option 2 - Remote-access VPN (IPsec client or SSL VPN portal): individual registered users connect from any location with a VPN client or browser, authenticate (username/ password plus a second factor or certificate) and get access only to the two systems. Good for few users or travelling staff.
Diagram: [User laptop with VPN client] - Internet - (SSL/ IPsec VPN) - [HQ VPN gateway] - [Finance/ Revenue servers].
Option 3 - Private WAN: a leased line or MPLS VPN service from a telecom carrier, or the government WAN/ GovNet where it reaches the districts, linking each district office to HQ without crossing the public Internet. More reliable and private but costlier.
Diagram: [District LAN] - [Router] - carrier MPLS/ government WAN - [HQ edge router] - [Firewall] - [Servers].
In all options the applications also use HTTPS (TLS) and individual logins, the firewall allows district traffic only to the Finance and Revenue systems (the HR system stays HQ-only), and logs are monitored. Recommendation: site-to-site IPsec VPN for each district office now, moving to the government WAN as it is extended, with remote-access VPN as a backup.', null, '[{"point": "Option 1: site-to-site IPsec VPN over the Internet between each district office router/ firewall and the HQ firewall - encrypted tunnel; cheap (3)", "marks": 3}, {"point": "Option 2: remote-access/ SSL VPN for individual users (VPN client or web portal) with authentication (2FA) (3)", "marks": 3}, {"point": "Option 3: private WAN/ leased line or MPLS VPN from the carrier (or the government network where it reaches the district) - private, reliable, costlier; HTTPS/ TLS on the applications in all options (3)", "marks": 3}, {"point": "Diagrams for the options with labels, plus access control: only Finance and Revenue systems reachable from district VLAN/ VPN group; HR system HQ-only (4)", "marks": 4}]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 13,
    1404, 'historical_official', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": ["Drawing answer: students sketch on paper and upload a photo; the model answer describes what the drawing should show."], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "source": {"title": "BCSE 2011 Main Examination, Technical Paper III, IT 3 Years", "year": 2011, "url": "https://rcsc.gov.bt/technical-paper-iii/"}}'::jsonb, 'me-technical-3-ict3y2011-case2', 4, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'C2Q4', id from nq;
insert into public.question_appearances (question_id, year) select id, 2011 from me_q where key = 'C2Q4' on conflict do nothing;
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Content', 'Correct facts, terms, working and reasoning; answers exactly what is asked.', 8.0, 1 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Application', 'Applies the idea to the situation (Bhutan, the case, the data) with examples or steps.', 3.0, 2 from me_q where key = 'C2Q4';
insert into public.rubric_criteria (question_id, label, description, max_marks, position) select id, 'Expression', 'Clear, organised answer; units and labels where needed.', 2.0, 3 from me_q where key = 'C2Q4';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'In E-R modelling, a weak entity is identified by', null, 'A weak entity has no key of its own attributes; it is identified through its owner entity (identifying relationship) plus its partial key, e.g. Dependent (employee_id, dependent_name).', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N1', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Any foreign key in the table', false, 1), ('B', 'Its partial key (discriminator) together with the primary key of its identifying (owner) entity', true, 2), ('C', 'A surrogate key generated by the database', false, 3), ('D', 'Its own primary key only', false, 4)) as v(label, body, ok, pos) where me_q.key = 'N1';
with nq as (
  insert into public.questions (stage, question_type, stem, model_answer, explanation, key_points, subject_id, topic_id, paper_id, difficulty, marks,
                                estimated_seconds, origin, status, parent_question_id, variation_type, ai_review, passage_group, passage_position, verified_by, subject_group_id, specialisation_id, image_url)
  values ('ME', 'mcq', 'Which CPU register holds the address of the next instruction to be fetched?', null, 'The program counter holds the address of the next instruction; it is copied to the MAR at the start of each fetch and then incremented. The IR holds the instruction being executed.', '[]'::jsonb, (select id from public.subjects where slug = 'subject-specialisation'),
    (select t.id from public.topics t where t.subject_id = (select id from public.subjects where slug = 'subject-specialisation') and t.slug = 'ict'), (select id from public.exam_papers where code = 'me-technical-3'), 'standard', 1,
    60, 'ai_variation', 'awaiting_review',
    null, null,
    '{"verdict": "pass", "issues": [], "checker_notes": "Model answer, marking guide and rubric written by Claude from the RCSC paper; facts were checked against what is widely published, but please read before publishing. Real past-paper questions keep RCSC wording.", "batch": "ME Paper III (Technical, ICT): BCSE 2011 (IT 3 Years), batch 1", "what_changed": "Same kind of question as the RCSC paper (same part, marks and skills), on a new topic."}'::jsonb, null, null, null, null, (select id from public.specialisations where code = 'ict'), null)
  returning id
)
insert into me_q select 'N2', id from nq;
insert into public.question_options (question_id, label, body, is_correct, position) select me_q.id, v.label, v.body, v.ok, v.pos from me_q, (values ('A', 'Accumulator (ACC)', false, 1), ('B', 'Instruction Register (IR)', false, 2), ('C', 'Memory Buffer Register (MBR)', false, 3), ('D', 'Program Counter (PC)', true, 4)) as v(label, body, ok, pos) where me_q.key = 'N2';
commit;
